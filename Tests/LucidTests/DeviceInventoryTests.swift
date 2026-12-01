import XCTest
@testable import Lucid

final class DeviceInventoryTests: XCTestCase {
    func testLiveSourceIdentifiesPhysicalOrSimulatorExecutionTarget() {
        let targetKind = SystemDeviceInformationSource().targetKind

        #if targetEnvironment(simulator)
        XCTAssertEqual(targetKind, .simulator)
        #else
        XCTAssertEqual(targetKind, .physicalDevice)
        #endif
    }

    func testInventoryUsesOnlyValuesReturnedBySource() {
        let reader = DeviceInventoryReader(
            source: MockDeviceInformationSource(
                targetKind: .physicalDevice,
                hardwareIdentifier: "TEST-HARDWARE",
                operatingSystemVersion: "TEST-IOS",
                buildNumber: "TEST-BUILD"
            )
        )

        let inventory = reader.read()

        XCTAssertEqual(inventory.targetKind, .physicalDevice)
        XCTAssertEqual(inventory.hardwareIdentifier, .observed("TEST-HARDWARE"))
        XCTAssertEqual(inventory.operatingSystemVersion, .observed("TEST-IOS"))
        XCTAssertEqual(inventory.buildNumber, .observed("TEST-BUILD"))
    }

    func testMissingFirmwareAndBuildRemainUnavailable() {
        let reader = DeviceInventoryReader(
            source: MockDeviceInformationSource(
                targetKind: .simulator,
                hardwareIdentifier: nil,
                operatingSystemVersion: nil,
                buildNumber: nil
            )
        )

        let inventory = reader.read()

        XCTAssertEqual(inventory.targetKind, .simulator)
        XCTAssertEqual(inventory.hardwareIdentifier, .unavailable("Hardware identifier unavailable."))
        XCTAssertEqual(inventory.operatingSystemVersion, .unavailable("iOS version unavailable."))
        XCTAssertEqual(inventory.buildNumber, .unavailable("Exact build number unavailable."))
    }

    func testOrdinaryAppDoesNotClaimChipJailbreakOrHostDeviceAccess() {
        let inventory = DeviceInventory(
            targetKind: .physicalDevice,
            hardwareIdentifier: "TEST-HARDWARE",
            operatingSystemVersion: "TEST-IOS",
            buildNumber: "TEST-BUILD"
        )

        XCTAssertEqual(
            inventory.chipFamily,
            .unavailable("iOS does not provide an ordinary-app API for reading the chip family. Verify it independently.")
        )
        XCTAssertEqual(
            inventory.jailbreakEnvironment,
            .unavailable("Lucid does not probe for or verify a jailbreak environment.")
        )
        XCTAssertEqual(
            inventory.externalDeviceConnection,
            .unavailable("An iOS app cannot enumerate devices connected to a separate Mac or Linux host.")
        )
    }

    func testUpstreamCatalogDoesNotClaimAnUnimplementedOperation() throws {
        let bundle = Bundle(for: DeviceInventoryTests.self)
        let url = try XCTUnwrap(bundle.url(forResource: "CompatibilityCatalog", withExtension: "json"))
        let data = try Data(contentsOf: url)
        let catalog = try XCTUnwrap(
            JSONSerialization.jsonObject(with: data) as? [String: Any]
        )
        let projects = try XCTUnwrap(catalog["projects"] as? [[String: Any]])

        XCTAssertFalse(projects.isEmpty)
        XCTAssertTrue(projects.allSatisfy { ($0["operationAvailability"] as? String) != "integrated" })
        XCTAssertTrue(projects.allSatisfy { ($0["compatibilityStatus"] as? String) == "unverified" })
    }
}

private struct MockDeviceInformationSource: DeviceInformationSource {
    let targetKind: DeviceTargetKind
    let hardwareIdentifierValue: String?
    let operatingSystemVersionValue: String?
    let buildNumberValue: String?

    init(
        targetKind: DeviceTargetKind,
        hardwareIdentifier: String?,
        operatingSystemVersion: String?,
        buildNumber: String?
    ) {
        self.targetKind = targetKind
        hardwareIdentifierValue = hardwareIdentifier
        operatingSystemVersionValue = operatingSystemVersion
        buildNumberValue = buildNumber
    }

    func hardwareIdentifier() -> String? { hardwareIdentifierValue }
    func operatingSystemVersion() -> String? { operatingSystemVersionValue }
    func buildNumber() -> String? { buildNumberValue }
}
