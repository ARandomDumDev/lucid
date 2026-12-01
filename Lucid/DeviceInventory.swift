import Darwin
import Foundation
import UIKit

enum DeviceTargetKind: String, Equatable {
    case physicalDevice
    case simulator

    var title: String {
        switch self {
        case .physicalDevice: "Physical device running Lucid"
        case .simulator: "iOS Simulator"
        }
    }
}

enum DeviceObservation: Equatable {
    case observed(String)
    case unavailable(String)
}

struct DeviceInventory: Equatable {
    let targetKind: DeviceTargetKind
    let hardwareIdentifier: DeviceObservation
    let operatingSystemVersion: DeviceObservation
    let buildNumber: DeviceObservation

    var chipFamily: DeviceObservation {
        .unavailable("iOS does not provide an ordinary-app API for reading the chip family. Verify it independently.")
    }

    var jailbreakEnvironment: DeviceObservation {
        .unavailable("Lucid does not probe for or verify a jailbreak environment.")
    }

    var externalDeviceConnection: DeviceObservation {
        .unavailable("An iOS app cannot enumerate devices connected to a separate Mac or Linux host.")
    }

    init(
        targetKind: DeviceTargetKind,
        hardwareIdentifier: String?,
        operatingSystemVersion: String?,
        buildNumber: String?
    ) {
        self.targetKind = targetKind
        self.hardwareIdentifier = Self.observation(hardwareIdentifier, unavailableMessage: "Hardware identifier unavailable.")
        self.operatingSystemVersion = Self.observation(operatingSystemVersion, unavailableMessage: "iOS version unavailable.")
        self.buildNumber = Self.observation(buildNumber, unavailableMessage: "Exact build number unavailable.")
    }

    private static func observation(_ value: String?, unavailableMessage: String) -> DeviceObservation {
        guard let value, !value.isEmpty else {
            return .unavailable(unavailableMessage)
        }
        return .observed(value)
    }
}

protocol DeviceInformationSource {
    var targetKind: DeviceTargetKind { get }
    func hardwareIdentifier() -> String?
    func operatingSystemVersion() -> String?
    func buildNumber() -> String?
}

struct DeviceInventoryReader {
    private let source: any DeviceInformationSource

    init(source: any DeviceInformationSource = SystemDeviceInformationSource()) {
        self.source = source
    }

    func read() -> DeviceInventory {
        DeviceInventory(
            targetKind: source.targetKind,
            hardwareIdentifier: source.hardwareIdentifier(),
            operatingSystemVersion: source.operatingSystemVersion(),
            buildNumber: source.buildNumber()
        )
    }
}

struct SystemDeviceInformationSource: DeviceInformationSource {
    var targetKind: DeviceTargetKind {
        #if targetEnvironment(simulator)
        .simulator
        #else
        .physicalDevice
        #endif
    }

    func hardwareIdentifier() -> String? {
        #if targetEnvironment(simulator)
        ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"]
        #else
        readSystemValue(named: "hw.machine")
        #endif
    }

    func operatingSystemVersion() -> String? {
        UIDevice.current.systemVersion
    }

    func buildNumber() -> String? {
        #if targetEnvironment(simulator)
        nil
        #else
        readSystemValue(named: "kern.osversion")
        #endif
    }

    private func readSystemValue(named name: String) -> String? {
        var size = 0
        let sizeResult = name.withCString {
            sysctlbyname($0, nil, &size, nil, 0)
        }
        guard sizeResult == 0, size > 1 else { return nil }

        var buffer = [CChar](repeating: 0, count: size)
        let readResult = name.withCString { namePointer in
            buffer.withUnsafeMutableBufferPointer { bufferPointer in
                sysctlbyname(namePointer, bufferPointer.baseAddress, &size, nil, 0)
            }
        }
        guard readResult == 0,
              let terminator = buffer.firstIndex(of: 0),
              terminator > 0 else {
            return nil
        }
        return String(decoding: buffer[..<terminator].map { UInt8(bitPattern: $0) }, as: UTF8.self)
    }
}
