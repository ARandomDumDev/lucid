import Foundation
import SwiftUI

private enum ExplorerPalette {
    static let midnight = Color(red: 16.0 / 255.0, green: 20.0 / 255.0, blue: 38.0 / 255.0)
    static let blue = Color(red: 120.0 / 255.0, green: 155.0 / 255.0, blue: 1.0)
    static let mist = Color(red: 220.0 / 255.0, green: 231.0 / 255.0, blue: 1.0)
    static let violet = Color(red: 183.0 / 255.0, green: 164.0 / 255.0, blue: 1.0)
    static let muted = Color(red: 159.0 / 255.0, green: 171.0 / 255.0, blue: 204.0 / 255.0)
    static let surface = Color.white.opacity(0.055)
    static let border = Color.white.opacity(0.09)
}

private enum CompatibilityStatus: String, Codable {
    case supported
    case unsupported
    case unverified

    var title: String {
        switch self {
        case .supported: "Supported"
        case .unsupported: "Unsupported"
        case .unverified: "Unverified compatibility"
        }
    }

    var tint: Color {
        switch self {
        case .supported: .green
        case .unsupported: .red
        case .unverified: ExplorerPalette.muted
        }
    }
}

private enum FirmwareReleaseType: String, Codable {
    case publicRelease = "public"
    case developerBeta = "developerBeta"
    case publicBeta = "publicBeta"

    var title: String {
        switch self {
        case .publicRelease: "Public release"
        case .developerBeta: "Developer beta"
        case .publicBeta: "Public beta"
        }
    }
}

private enum DreamState: String, Codable, CaseIterable, Identifiable {
    case lucidDream
    case halfAsleep
    case daydream

    var id: String { rawValue }

    var title: String {
        switch self {
        case .lucidDream: "Lucid Dream"
        case .halfAsleep: "Half-Asleep / Sleepwalking"
        case .daydream: "Daydream"
        }
    }

    var description: String {
        switch self {
        case .lucidDream: "Full control. You can do anything."
        case .halfAsleep: "SpringBoard & app tweaks active, kernel still dozing."
        case .daydream: "Stock iOS, just unlocking hidden features."
        }
    }

    var stages: [String] {
        switch self {
        case .lucidDream:
            [
                "Compatibility verification",
                "Exploit initialization simulation",
                "Jailbreak environment initialization",
                "Rootless or rootful environment selection",
                "System customization initialization",
                "Complete"
            ]
        case .halfAsleep:
            [
                "Compatibility verification",
                "SpringBoard customization initialization",
                "Application tweak initialization",
                "Complete"
            ]
        case .daydream:
            [
                "MobileGestalt compatibility verification",
                "Feature configuration",
                "Supported customization initialization",
                "Complete"
            ]
        }
    }
}

private enum ProjectCategory: String, Codable {
    case fullJailbreak
    case semiJailbreak
    case jailbreakBootstrap
    case exploitResearch
    case sandboxEscape
    case bootROMExploit
    case kernelExploit
    case customization
    case mobileGestalt
    case compatibilityPort
    case permanentSigning

    var title: String {
        switch self {
        case .fullJailbreak: "Full jailbreak"
        case .semiJailbreak: "Semi-jailbreak"
        case .jailbreakBootstrap: "Jailbreak bootstrap"
        case .exploitResearch: "Exploit research"
        case .sandboxEscape: "Sandbox escape"
        case .bootROMExploit: "BootROM exploit"
        case .kernelExploit: "Kernel exploit research"
        case .customization: "Customization"
        case .mobileGestalt: "MobileGestalt customization"
        case .compatibilityPort: "Compatibility project"
        case .permanentSigning: "Permanent-signing tool"
        }
    }
}

private struct DreamStateCompatibility: Codable {
    let lucidDream: CompatibilityStatus
    let halfAsleep: CompatibilityStatus
    let daydream: CompatibilityStatus

    func status(for state: DreamState) -> CompatibilityStatus {
        switch state {
        case .lucidDream: lucidDream
        case .halfAsleep: halfAsleep
        case .daydream: daydream
        }
    }
}

private struct FirmwareRecord: Codable, Identifiable {
    let id: String
    let majorVersion: Int
    let version: String
    let buildNumbers: [String]
    let releaseType: FirmwareReleaseType
    let deviceModels: [String]
    let chipFamilies: [String]
    let compatibleJailbreakProjects: [String]
    let compatibleExploitProjects: [String]
    let compatibleCustomizationProjects: [String]
    let dreamStateCompatibility: DreamStateCompatibility
    let rootEnvironment: String
    let openSourceStatus: String
    let license: String?
    let repositoryURL: URL?
    let supportedFunctionality: [String]
    let knownLimitations: [String]
    let compatibilityStatus: CompatibilityStatus
    let verificationDate: String
    let sourceURL: URL
}

private struct ProjectCompatibilityRecord: Codable {
    let firmwareVersions: [String]
    let buildNumbers: [String]
    let deviceModels: [String]
    let chipFamilies: [String]
    let dreamStates: [DreamState]
    let status: CompatibilityStatus
    let rootEnvironment: String
    let chipLimitation: String
    let mobileGestaltWriteCapability: Bool
    let functionality: [String]
    let limitations: [String]
}

private struct ResearchProject: Codable, Identifiable {
    let id: String
    let name: String
    let category: ProjectCategory
    let description: String
    let repositoryURL: URL?
    let projectURL: URL?
    let releaseURL: URL?
    let license: String
    let openSourceStatus: String
    let maintenanceStatus: String
    let compatibilityStatus: CompatibilityStatus
    let firmwareCompatibility: [ProjectCompatibilityRecord]
    let chipFamilies: [String]
    let supportedDevices: [String]
    let dreamStates: [DreamState]
    let rootEnvironment: String
    let supportedFunctionality: [String]
    let limitations: [String]
    let verificationDate: String
    let sourceURL: URL?
    let documentedCompatibility: [String]
    let requiredHostEnvironment: String
    let requiredDependencies: [String]
    let documentedInterfaces: [String]
    let integrationAvailability: String
    let verificationMethods: [String]
    let restartAvailability: String
    let documentedRebootInterface: String
    let operationAvailability: String
    let upstreamRelationship: String

    var officialURL: URL? { repositoryURL ?? projectURL }

    var openSourceTitle: String {
        switch openSourceStatus {
        case "openSource": "Open source"
        case "closedSource": "Closed source"
        default: "Unverified"
        }
    }
}

private struct HardwareExploit: Codable, Identifiable {
    let id: String
    let name: String
    let chipFamilies: [String]
    let affectedDevices: [String]
    let firmwareCompatibility: [String]
    let openSourceStatus: String
    let repositoryURL: URL?
    let releaseStatus: String
}

private struct CompatibilityCatalog: Codable {
    let schemaVersion: Int
    let snapshotDate: String
    let releaseHistorySource: URL
    let officialReleaseSource: URL
    let releaseHistoryScope: String
    let majorVersions: [Int]
    let skippedMajorVersions: [Int]
    let chipFamilies: [String]
    let projects: [ResearchProject]
    let firmwares: [FirmwareRecord]
    let upcomingHardwareExploits: [HardwareExploit]?

    var sortedFirmwares: [FirmwareRecord] {
        firmwares.sorted {
            $0.version.localizedStandardCompare($1.version) == .orderedAscending
        }
    }
}

private enum SimulationStatus: String, Codable {
    case running
    case complete
    case failed
    case cancelled
}

private struct DreamSimulation: Codable {
    var status: SimulationStatus
    var dreamState: DreamState
    var projectName: String
    var firmwareVersion: String
    var buildNumber: String
    var deviceModel: String
    var chipFamily: String
    var stageIndex: Int
    var message: String?
}

struct CompatibilityExplorerView: View {
    @State private var catalog: CompatibilityCatalog?
    @State private var catalogError: String?
    @State private var persistenceError: String?
    @State private var selectedProject: ResearchProject?
    @State private var selectedFirmwareID = ""
    @State private var selectedBuildNumber = ""
    @State private var selectedProjectID = ""
    @State private var deviceModel = ""
    @State private var selectedChip = ""
    @State private var selectedDreamState: DreamState = .lucidDream
    @State private var firmwareSearch = ""
    @State private var projectSearch = ""
    @State private var selectedChipFilter = ""
    @State private var selectedDreamFilter = ""
    @State private var selectedOpenSourceFilter = "all"
    @State private var deviceInventory = DeviceInventoryReader().read()
    @State private var simulation: DreamSimulation?

    @AppStorage("lucid.compat.rootExpanded") private var rootExpanded = true
    @AppStorage("lucid.compat.expandedMajors") private var expandedMajorsStorage = ""
    @AppStorage("lucid.compat.expandedFirmwares") private var expandedFirmwaresStorage = ""
    @AppStorage("lucid.compat.savedSimulation") private var savedSimulation = ""

    private var expandedMajors: Set<Int> {
        Set(expandedMajorsStorage.split(separator: ",").compactMap { Int($0) })
    }

    private var expandedFirmwares: Set<String> {
        Set(expandedFirmwaresStorage.split(separator: ",").map(String.init))
    }

    private var selectedFirmware: FirmwareRecord? {
        catalog?.firmwares.first { $0.id == selectedFirmwareID }
    }

    private var selectedResearchProject: ResearchProject? {
        catalog?.projects.first { $0.id == selectedProjectID }
    }

    private var operationUnavailableReason: String {
        switch selectedDreamState {
        case .lucidDream:
            "Lucid has no supported jailbreak executor. Host-based tools require a separate Mac/Linux computer and USB/DFU access; standalone iOS jailbreak apps have no documented Lucid automation API."
        case .halfAsleep:
            "Lucid has no verified semi-jailbreak or customization adapter. The listed projects must be used through their own supported app and documentation."
        case .daydream:
            "Daydream is unavailable: Lucid has no authorized MobileGestalt write interface. A sandbox escape does not prove write access, supported features, or successful verification."
        }
    }

    private var compatibilityStatus: CompatibilityStatus {
        guard let firmware = selectedFirmware,
              let project = selectedResearchProject,
              !selectedBuildNumber.isEmpty,
              firmware.buildNumbers.contains(selectedBuildNumber),
              !deviceModel.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !selectedChip.isEmpty else {
            return .unverified
        }
        guard categorySupportsSelectedDreamState(project.category) else {
            return .unsupported
        }

        guard let record = project.firmwareCompatibility.first(where: {
            $0.firmwareVersions.contains(firmware.version)
                && $0.buildNumbers.contains(selectedBuildNumber)
                && $0.dreamStates.contains(selectedDreamState)
        }) else {
            return .unverified
        }
        if record.status == .unsupported {
            return .unsupported
        }
        guard record.status == .supported,
              project.compatibilityStatus == .supported,
              firmware.compatibilityStatus == .supported,
              firmware.dreamStateCompatibility.status(for: selectedDreamState) == .supported,
              firmware.deviceModels.contains(where: {
                  $0.localizedCaseInsensitiveCompare(deviceModel.trimmingCharacters(in: .whitespacesAndNewlines)) == .orderedSame
              }),
              firmware.chipFamilies.contains(selectedChip) else {
            return .unverified
        }
        guard record.deviceModels.contains(where: {
            $0.localizedCaseInsensitiveCompare(deviceModel.trimmingCharacters(in: .whitespacesAndNewlines)) == .orderedSame
        }) else {
            return .unverified
        }
        guard record.chipFamilies.contains(selectedChip) || record.chipLimitation == "noSpecificLimitationDocumented" else {
            return .unverified
        }
        switch selectedDreamState {
        case .lucidDream:
            guard project.category == .fullJailbreak,
                  record.rootEnvironment == "rootless" || record.rootEnvironment == "rootful" else {
                return .unverified
            }
        case .halfAsleep:
            guard project.category == .semiJailbreak, !record.functionality.isEmpty else {
                return .unverified
            }
        case .daydream:
            guard project.category == .mobileGestalt || project.category == .customization,
                  record.mobileGestaltWriteCapability,
                  !record.functionality.isEmpty else {
                return .unverified
            }
        }
        return .supported
    }

    private func categorySupportsSelectedDreamState(_ category: ProjectCategory) -> Bool {
        switch selectedDreamState {
        case .lucidDream:
            category == .fullJailbreak
        case .halfAsleep:
            category == .semiJailbreak
        case .daydream:
            category == .mobileGestalt || category == .customization
        }
    }

    private var filteredProjects: [ResearchProject] {
        guard let catalog else { return [] }
        return catalog.projects.filter { project in
            let matchesName = projectSearch.isEmpty
                || project.name.localizedCaseInsensitiveContains(projectSearch)
                || project.category.title.localizedCaseInsensitiveContains(projectSearch)
            let matchesChip = selectedChipFilter.isEmpty || project.chipFamilies.contains(selectedChipFilter)
            let matchesDream = selectedDreamFilter.isEmpty
                || project.dreamStates.contains { $0.rawValue == selectedDreamFilter }
            let matchesOpenSource: Bool
            switch selectedOpenSourceFilter {
            case "open": matchesOpenSource = project.openSourceStatus == "openSource"
            case "closed": matchesOpenSource = project.openSourceStatus == "closedSource"
            case "unverified": matchesOpenSource = project.openSourceStatus == "unverified"
            default: matchesOpenSource = true
            }
            return matchesName && matchesChip && matchesDream && matchesOpenSource
        }
    }

    private var firmwareSearchResults: [FirmwareRecord] {
        guard let catalog else { return [] }
        guard !firmwareSearch.isEmpty else { return catalog.sortedFirmwares }
        return catalog.sortedFirmwares.filter {
            $0.version.localizedCaseInsensitiveContains(firmwareSearch)
                || $0.buildNumbers.contains { $0.localizedCaseInsensitiveContains(firmwareSearch) }
        }
    }

    private let hasExecutableUpstreamAdapter = false

    private var operationCanRunInLucid: Bool {
        hasExecutableUpstreamAdapter
            && compatibilityStatus == .supported
            && selectedResearchProject?.operationAvailability == "integrated"
    }

    var body: some View {
        ZStack {
            ExplorerPalette.midnight.ignoresSafeArea()

            Circle()
                .fill(ExplorerPalette.blue.opacity(0.13))
                .frame(width: 350, height: 350)
                .blur(radius: 100)
                .offset(x: 170, y: -330)
                .accessibilityHidden(true)

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    researchNotice

                    if let catalog {
                        deviceInventoryCard
                        filterControls(catalog)
                        firmwareSection(catalog)
                        hardwareSection(catalog)
                        dreamSection(catalog)
                        dreamButtonSection(catalog)
                        projectCatalogSection(catalog)
                        upcomingExploitsSection(catalog)
                        catalogSource(catalog)
                    } else if let catalogError {
                        errorCard(title: "Compatibility catalog unavailable", message: catalogError)
                    } else {
                        ProgressView("Loading local research catalog")
                            .tint(ExplorerPalette.blue)
                            .foregroundStyle(ExplorerPalette.mist)
                            .frame(maxWidth: .infinity, minHeight: 180)
                    }

                    if let persistenceError {
                        errorCard(title: "Simulation state could not be saved", message: persistenceError)
                    }
                }
                .frame(maxWidth: 980)
                .padding(.horizontal, 22)
                .padding(.top, 24)
                .padding(.bottom, 40)
                .frame(maxWidth: .infinity)
            }
        }
        .preferredColorScheme(.dark)
        .sheet(item: $selectedProject) { project in
            ProjectDetailSheet(project: project)
        }
        .task {
            loadCatalog()
            restoreSimulation()
        }
        .onChange(of: selectedFirmwareID) { _, firmwareID in
            let builds = catalog?.firmwares.first { $0.id == firmwareID }?.buildNumbers ?? []
            if !builds.contains(selectedBuildNumber) {
                selectedBuildNumber = builds.count == 1 ? builds[0] : ""
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 21))
                    .foregroundStyle(ExplorerPalette.blue)
                Text("lucid")
                    .font(.system(size: 22, weight: .semibold, design: .rounded))
                    .tracking(-0.7)
                    .foregroundStyle(ExplorerPalette.mist)
                Spacer()
                Text("RESEARCH EXPLORER")
                    .font(.system(size: 9, weight: .semibold, design: .monospaced))
                    .tracking(0.8)
                    .foregroundStyle(ExplorerPalette.muted)
            }

            Text("Research before you dream.")
                .font(.system(size: 36, weight: .medium, design: .rounded))
                .tracking(-1.5)
                .foregroundStyle(ExplorerPalette.mist)

            Text("Firmware releases, upstream project research, and live read-only device details.")
                .font(.system(size: 14))
                .foregroundStyle(ExplorerPalette.muted)
        }
    }

    private var researchNotice: some View {
        Label(
            "Read-only research. Lucid does not execute exploits or modify this device; all project operations remain unavailable.",
            systemImage: "info.circle.fill"
        )
        .font(.system(size: 12))
        .foregroundStyle(ExplorerPalette.mist)
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(ExplorerPalette.blue.opacity(0.12), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(ExplorerPalette.blue.opacity(0.22), lineWidth: 1))
    }

    private var deviceInventoryCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("Live device inventory", systemImage: "iphone.gen3")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(ExplorerPalette.mist)
                Spacer()
                Text(deviceInventory.targetKind.title)
                    .font(.system(size: 9, weight: .medium))
                    .foregroundStyle(ExplorerPalette.blue)
            }

            inventoryRow("Hardware identifier", deviceInventory.hardwareIdentifier)
            inventoryRow("iOS version", deviceInventory.operatingSystemVersion)
            inventoryRow("Exact build", deviceInventory.buildNumber)
            inventoryRow("Chip family", deviceInventory.chipFamily)
            inventoryRow("Jailbreak environment", deviceInventory.jailbreakEnvironment)
            inventoryRow("External USB device", deviceInventory.externalDeviceConnection)

            HStack(spacing: 10) {
                Button("Refresh local info") {
                    deviceInventory = DeviceInventoryReader().read()
                }
                .buttonStyle(.plain)
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(ExplorerPalette.blue)

                Button("Use local firmware") {
                    applyDetectedFirmware()
                }
                .buttonStyle(.plain)
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(ExplorerPalette.blue)
                .disabled(!canApplyDetectedFirmware)
                .opacity(canApplyDetectedFirmware ? 1 : 0.45)
            }

            Text("This reports the device running Lucid. It does not discover a separate phone connected to a computer or inspect the installed jailbreak state.")
                .font(.system(size: 10))
                .foregroundStyle(ExplorerPalette.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(ExplorerPalette.border, lineWidth: 1))
    }

    private var canApplyDetectedFirmware: Bool {
        guard case let .observed(version) = deviceInventory.operatingSystemVersion,
              case let .observed(build) = deviceInventory.buildNumber,
              let firmware = catalog?.firmwares.first(where: { $0.version == version }) else {
            return false
        }
        return firmware.buildNumbers.contains(build)
    }

    private func inventoryRow(_ title: String, _ observation: DeviceObservation) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(title)
                .font(.system(size: 10, weight: .medium))
                .foregroundStyle(ExplorerPalette.muted)
            Spacer(minLength: 8)
            Text(observationText(observation))
                .font(.system(size: 10, design: .monospaced))
                .foregroundStyle(observationColor(observation))
                .multilineTextAlignment(.trailing)
                .textSelection(.enabled)
        }
    }

    private func observationText(_ observation: DeviceObservation) -> String {
        switch observation {
        case let .observed(value): value
        case let .unavailable(reason): reason
        }
    }

    private func observationColor(_ observation: DeviceObservation) -> Color {
        switch observation {
        case .observed: ExplorerPalette.mist
        case .unavailable: ExplorerPalette.muted
        }
    }

    private func applyDetectedFirmware() {
        guard case let .observed(version) = deviceInventory.operatingSystemVersion,
              case let .observed(build) = deviceInventory.buildNumber,
              let firmware = catalog?.firmwares.first(where: {
                  $0.version == version && $0.buildNumbers.contains(build)
              }) else {
            return
        }
        selectedFirmwareID = firmware.id
        selectedBuildNumber = build
        if case let .observed(identifier) = deviceInventory.hardwareIdentifier {
            deviceModel = identifier
        }
    }

    private func filterControls(_ catalog: CompatibilityCatalog) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("RESEARCH FILTERS")
                .font(.system(size: 10, weight: .semibold, design: .monospaced))
                .tracking(0.8)
                .foregroundStyle(ExplorerPalette.muted)

            searchField("Search firmware or build", text: $firmwareSearch, symbol: "magnifyingglass")
            searchField("Search jailbreak projects", text: $projectSearch, symbol: "square.grid.2x2")

            HStack(spacing: 10) {
                filterPicker(title: "Chip", selection: $selectedChipFilter) {
                    Text("All chips").tag("")
                    ForEach(catalog.chipFamilies, id: \.self) { chip in
                        Text(chip).tag(chip)
                    }
                }

                filterPicker(title: "Dream State", selection: $selectedDreamFilter) {
                    Text("All states").tag("")
                    ForEach(DreamState.allCases) { state in
                        Text(state.title).tag(state.rawValue)
                    }
                }

                filterPicker(title: "Source", selection: $selectedOpenSourceFilter) {
                    Text("All").tag("all")
                    Text("Open source").tag("open")
                    Text("Closed source").tag("closed")
                    Text("Unverified").tag("unverified")
                }
            }
        }
        .padding(16)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(ExplorerPalette.border, lineWidth: 1))
    }

    private func searchField(_ prompt: String, text: Binding<String>, symbol: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: symbol)
                .foregroundStyle(ExplorerPalette.muted)
            TextField(prompt, text: text)
                .font(.system(size: 13))
                .foregroundStyle(ExplorerPalette.mist)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            if !text.wrappedValue.isEmpty {
                Button {
                    text.wrappedValue = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(ExplorerPalette.muted)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 13)
        .frame(height: 44)
        .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 13))
    }

    private func filterPicker<Content: View>(
        title: String,
        selection: Binding<String>,
        @ViewBuilder content: () -> Content
    ) -> some View {
        Picker(title, selection: selection, content: content)
            .font(.system(size: 11, weight: .medium))
            .tint(ExplorerPalette.mist)
            .pickerStyle(.menu)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 7)
            .frame(height: 40)
            .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 11))
    }

    private func firmwareSection(_ catalog: CompatibilityCatalog) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("iOS 7–27")
                        .font(.system(size: 23, weight: .semibold, design: .rounded))
                        .foregroundStyle(ExplorerPalette.mist)
                    Text("\(catalog.firmwares.count) public firmware releases in the local snapshot")
                        .font(.system(size: 11))
                        .foregroundStyle(ExplorerPalette.muted)
                }
                Spacer()
                Button("Expand all") { setAllExpanded(catalog, expanded: true) }
                    .buttonStyle(.plain)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(ExplorerPalette.blue)
                Button("Collapse all") { setAllExpanded(catalog, expanded: false) }
                    .buttonStyle(.plain)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(ExplorerPalette.blue)
            }

            Button {
                rootExpanded.toggle()
            } label: {
                HStack(spacing: 11) {
                    Image(systemName: rootExpanded ? "chevron.down" : "chevron.right")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(ExplorerPalette.blue)
                    Text("iOS 7–27")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(ExplorerPalette.mist)
                    Spacer()
                    Text("\(catalog.majorVersions.count) iOS major releases")
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundStyle(ExplorerPalette.muted)
                }
                .padding(14)
                .background(Color.white.opacity(0.035), in: RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)

            if rootExpanded {
                VStack(spacing: 9) {
                    ForEach(Array(7...27), id: \.self) { major in
                        majorVersionSection(major, catalog: catalog)
                    }
                }
                .padding(.leading, 14)
            }
        }
        .padding(17)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 23))
        .overlay(RoundedRectangle(cornerRadius: 23).stroke(ExplorerPalette.border, lineWidth: 1))
    }

    @ViewBuilder
    private func majorVersionSection(_ major: Int, catalog: CompatibilityCatalog) -> some View {
        let releases = firmwareSearchResults.filter { $0.majorVersion == major }
        if !releases.isEmpty {
            VStack(alignment: .leading, spacing: 8) {
                Button {
                    toggleMajor(major)
                } label: {
                    HStack(spacing: 9) {
                        Image(systemName: expandedMajors.contains(major) ? "chevron.down" : "chevron.right")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundStyle(ExplorerPalette.blue)
                        Text("iOS \(major)")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(ExplorerPalette.mist)
                        Spacer()
                        Text("\(releases.count) versions")
                            .font(.system(size: 10))
                            .foregroundStyle(ExplorerPalette.muted)
                    }
                    .padding(.vertical, 11)
                    .padding(.horizontal, 12)
                    .background(Color.white.opacity(0.035), in: RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)

                if expandedMajors.contains(major) {
                    VStack(spacing: 7) {
                        ForEach(releases) { firmwareRow($0) }
                    }
                    .padding(.leading, 12)
                }
            }
        } else if firmwareSearch.isEmpty && catalog.skippedMajorVersions.contains(major) {
            HStack(spacing: 9) {
                Image(systemName: "minus.circle")
                    .font(.system(size: 10))
                    .foregroundStyle(ExplorerPalette.muted)
                Text("iOS \(major)")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(ExplorerPalette.muted)
                Spacer()
                Text("No release used this version number")
                    .font(.system(size: 9))
                    .foregroundStyle(ExplorerPalette.muted)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 9)
        }
    }

    private func firmwareRow(_ firmware: FirmwareRecord) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                selectedFirmwareID = firmware.id
                toggleFirmware(firmware.id)
            } label: {
                HStack(spacing: 9) {
                    Image(systemName: expandedFirmwares.contains(firmware.id) ? "chevron.down" : "chevron.right")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(ExplorerPalette.blue)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(firmware.version)
                            .font(.system(size: 13, weight: .medium, design: .monospaced))
                            .foregroundStyle(ExplorerPalette.mist)
                        Text(firmware.buildNumbers.isEmpty ? "Build unverified" : firmware.buildNumbers.joined(separator: " · "))
                            .font(.system(size: 9, design: .monospaced))
                            .foregroundStyle(ExplorerPalette.muted)
                            .lineLimit(1)
                    }
                    Spacer()
                    Text(firmware.releaseType.title)
                        .font(.system(size: 9, weight: .medium))
                        .foregroundStyle(ExplorerPalette.muted)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 5)
                        .background(Color.white.opacity(0.06), in: Capsule())
                }
                .padding(10)
                .background(selectedFirmwareID == firmware.id ? ExplorerPalette.blue.opacity(0.10) : Color.clear,
                            in: RoundedRectangle(cornerRadius: 11))
            }
            .buttonStyle(.plain)

            if expandedFirmwares.contains(firmware.id) {
                firmwareProjectDetails(firmware)
                    .padding(.leading, 27)
                    .padding(.trailing, 10)
                    .padding(.bottom, 10)
            }
        }
        .background(Color.black.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
    }

    private func firmwareProjectDetails(_ firmware: FirmwareRecord) -> some View {
        let matchingProjects = catalog?.projects.filter { project in
            project.firmwareCompatibility.contains { record in
                record.firmwareVersions.contains(firmware.version)
                    && record.buildNumbers.contains(selectedBuildNumber)
                    && record.status == .supported
                    && (selectedChipFilter.isEmpty || record.chipFamilies.contains(selectedChipFilter))
            }
        } ?? []

        return VStack(alignment: .leading, spacing: 9) {
            Text("Project compatibility")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(ExplorerPalette.mist)
            if matchingProjects.isEmpty {
                Text("No verified project compatibility record for iOS \(firmware.version). Research entries are not assumed to support this release.")
                    .font(.system(size: 11))
                    .foregroundStyle(ExplorerPalette.muted)
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                ForEach(matchingProjects) { project in
                    projectRow(project)
                }
            }
        }
        .padding(.top, 7)
    }

    private func hardwareSection(_ catalog: CompatibilityCatalog) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeading("Hardware compatibility", subtitle: "Select a model and chip; unknown pairings remain unverified.")

            VStack(alignment: .leading, spacing: 10) {
                Text("DEVICE MODEL")
                    .font(.system(size: 9, weight: .semibold, design: .monospaced))
                    .tracking(0.7)
                    .foregroundStyle(ExplorerPalette.muted)
                TextField("Enter exact model or hardware identifier", text: $deviceModel)
                    .font(.system(size: 13))
                    .foregroundStyle(ExplorerPalette.mist)
                    .textInputAutocapitalization(.words)
                    .padding(.horizontal, 12)
                    .frame(height: 44)
                    .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 12))

                Text("CHIP FAMILY")
                    .font(.system(size: 9, weight: .semibold, design: .monospaced))
                    .tracking(0.7)
                    .foregroundStyle(ExplorerPalette.muted)
                Picker("Chip family", selection: $selectedChip) {
                    Text("Choose chip").tag("")
                    ForEach(catalog.chipFamilies, id: \.self) { chip in
                        Text(chip).tag(chip)
                    }
                }
                .tint(ExplorerPalette.mist)
                .padding(.horizontal, 10)
                .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 12))
            }

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 65), spacing: 8)], spacing: 8) {
                ForEach(catalog.chipFamilies, id: \.self) { chip in
                    Button {
                        selectedChip = chip
                    } label: {
                        Text(chip)
                            .font(.system(size: 10, weight: .medium, design: .monospaced))
                            .foregroundStyle(selectedChip == chip ? ExplorerPalette.midnight : ExplorerPalette.mist)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 9)
                            .background(selectedChip == chip ? ExplorerPalette.blue : Color.white.opacity(0.055),
                                        in: RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.plain)
                }
            }

            Text("Lucid does not infer a chip from a product name. iOS does not expose a public chip-family API to ordinary apps; unknown hardware stays unverified.")
                .font(.system(size: 10))
                .foregroundStyle(ExplorerPalette.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(17)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ExplorerPalette.border, lineWidth: 1))
    }

    private func dreamSection(_ catalog: CompatibilityCatalog) -> some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionHeading("Choose a Dream State", subtitle: "Each mode has independent requirements and simulation stages.")

            ForEach(DreamState.allCases) { state in
                Button {
                    selectedDreamState = state
                } label: {
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: selectedDreamState == state ? "largecircle.fill.circle" : "circle")
                            .font(.system(size: 18))
                            .foregroundStyle(selectedDreamState == state ? ExplorerPalette.blue : ExplorerPalette.muted)
                            .padding(.top, 1)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(state.title)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(ExplorerPalette.mist)
                            Text(state.description)
                                .font(.system(size: 11))
                                .foregroundStyle(ExplorerPalette.muted)
                            Text("\(state.stages.count) simulation stages")
                                .font(.system(size: 9, design: .monospaced))
                                .foregroundStyle(ExplorerPalette.blue)
                            if state == .lucidDream {
                                Text("Rootless is not unrestricted root access; the selected environment must be verified.")
                                    .font(.system(size: 10))
                                    .foregroundStyle(ExplorerPalette.muted)
                            }
                        }
                        Spacer()
                        if let firmware = selectedFirmware {
                            Text(firmware.dreamStateCompatibility.status(for: state).title)
                                .font(.system(size: 9, weight: .medium))
                                .foregroundStyle(firmware.dreamStateCompatibility.status(for: state).tint)
                        }
                    }
                    .padding(13)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(selectedDreamState == state ? ExplorerPalette.blue.opacity(0.09) : Color.black.opacity(0.12),
                                in: RoundedRectangle(cornerRadius: 14))
                    .overlay(RoundedRectangle(cornerRadius: 14)
                        .stroke(selectedDreamState == state ? ExplorerPalette.blue.opacity(0.35) : ExplorerPalette.border,
                                lineWidth: 1))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(17)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ExplorerPalette.border, lineWidth: 1))
    }

    private func dreamButtonSection(_ catalog: CompatibilityCatalog) -> some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionHeading("Dream", subtitle: "A local state simulation. No host-device changes are made.")

            Picker("Firmware", selection: $selectedFirmwareID) {
                Text("Choose firmware").tag("")
                ForEach(catalog.sortedFirmwares) { firmware in
                    Text("iOS \(firmware.version)").tag(firmware.id)
                }
            }
            .tint(ExplorerPalette.mist)
            .padding(.horizontal, 10)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 12))

            Picker("Project", selection: $selectedProjectID) {
                Text("Choose a project").tag("")
                ForEach(catalog.projects) { project in
                    Text(project.name).tag(project.id)
                }
            }
            .tint(ExplorerPalette.mist)
            .padding(.horizontal, 10)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 12))

            if let firmware = selectedFirmware {
                Label("iOS \(firmware.version) · \(selectedBuildNumber.isEmpty ? "choose exact build" : selectedBuildNumber)",
                      systemImage: "iphone")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundStyle(ExplorerPalette.muted)
            }
            Picker("Build number", selection: $selectedBuildNumber) {
                Text(selectedFirmware?.buildNumbers.isEmpty == false ? "Choose exact build" : "No verified build recorded")
                    .tag("")
                ForEach(selectedFirmware?.buildNumbers ?? [], id: \.self) { build in
                    Text(build).tag(build)
                }
            }
            .tint(ExplorerPalette.mist)
            .padding(.horizontal, 10)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 12))

            if let project = selectedResearchProject {
                HStack {
                    Text(project.name)
                        .foregroundStyle(ExplorerPalette.mist)
                    Spacer()
                    Text(project.category.title)
                        .foregroundStyle(ExplorerPalette.muted)
                }
                .font(.system(size: 11))
            }

            HStack(spacing: 8) {
                Circle()
                    .fill(compatibilityStatus.tint)
                    .frame(width: 8, height: 8)
                Text(compatibilityStatus.title)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(compatibilityStatus.tint)
                Spacer()
                if compatibilityStatus == .unsupported {
                    Text("your phone is too caffeinated")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(ExplorerPalette.muted)
                }
            }
            .padding(12)
            .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 12))

            Button(action: {}) {
                HStack(spacing: 10) {
                    Image(systemName: "moon.stars.fill")
                    Text("Dream")
                    Spacer()
                    Text(operationCanRunInLucid ? "Run upstream operation" : "Operation unavailable")
                        .font(.system(size: 10, weight: .medium))
                }
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(ExplorerPalette.midnight)
                .padding(.horizontal, 17)
                .frame(height: 54)
                .frame(maxWidth: .infinity)
                .background(operationCanRunInLucid ? ExplorerPalette.mist : ExplorerPalette.muted.opacity(0.35),
                            in: RoundedRectangle(cornerRadius: 16))
            }
            .buttonStyle(.plain)
            .disabled(!operationCanRunInLucid || simulation?.status == .running)
            .opacity(operationCanRunInLucid ? 1 : 0.6)

            if compatibilityStatus == .unverified {
                Text("Unverified compatibility")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(ExplorerPalette.muted)
            } else if compatibilityStatus == .unsupported {
                Text("your phone is too caffeinated")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(ExplorerPalette.muted)
            }

            Text(operationUnavailableReason)
                .font(.system(size: 11))
                .foregroundStyle(ExplorerPalette.muted)
                .fixedSize(horizontal: false, vertical: true)

            simulationCard
        }
        .padding(17)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ExplorerPalette.border, lineWidth: 1))
    }

    @ViewBuilder
    private var simulationCard: some View {
        if let simulation {
            VStack(alignment: .leading, spacing: 11) {
                HStack {
                    Label("Previous virtual preview", systemImage: "waveform.path")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(ExplorerPalette.mist)
                    Spacer()
                    Text(simulation.status.rawValue.capitalized)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(simulation.status == .complete ? .green : ExplorerPalette.blue)
                }
                Text("\(simulation.dreamState.title) · \(simulation.projectName) · iOS \(simulation.firmwareVersion) (\(simulation.buildNumber))")
                    .font(.system(size: 10))
                    .foregroundStyle(ExplorerPalette.muted)
                    .fixedSize(horizontal: false, vertical: true)
                Text("Historical in-app preview only. This record does not indicate a device operation or jailbreak.")
                    .font(.system(size: 10))
                    .foregroundStyle(ExplorerPalette.muted)
                    .fixedSize(horizontal: false, vertical: true)

                ForEach(Array(simulation.dreamState.stages.enumerated()), id: \.offset) { index, stage in
                    HStack(spacing: 9) {
                        Image(systemName: stageSymbol(for: index, simulation: simulation))
                            .foregroundStyle(stageTint(for: index, simulation: simulation))
                            .frame(width: 15)
                        Text(stage)
                            .font(.system(size: 10))
                            .foregroundStyle(index <= simulation.stageIndex ? ExplorerPalette.mist : ExplorerPalette.muted)
                        Spacer()
                    }
                }

                if let message = simulation.message {
                    Text(message)
                        .font(.system(size: 10))
                        .foregroundStyle(simulation.status == .failed ? .red : ExplorerPalette.muted)
                }

                Button("Clear preview record") {
                    clearSimulationRecord()
                }
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(ExplorerPalette.blue)
                .buttonStyle(.plain)
            }
            .padding(13)
            .background(Color.black.opacity(0.16), in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private func projectCatalogSection(_ catalog: CompatibilityCatalog) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeading("Project catalog", subtitle: "\(filteredProjects.count) indexed entries · compatibility is not inferred.")
            if filteredProjects.isEmpty {
                Text("No projects match these filters. Unverified chip and Dream State data is not treated as a match.")
                    .font(.system(size: 11))
                    .foregroundStyle(ExplorerPalette.muted)
                    .padding(.vertical, 8)
            } else {
                ForEach(filteredProjects) { project in
                    projectRow(project)
                }
            }
        }
        .padding(17)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ExplorerPalette.border, lineWidth: 1))
    }

    private func projectRow(_ project: ResearchProject) -> some View {
        HStack(spacing: 10) {
            Button {
                selectedProjectID = project.id
            } label: {
                VStack(alignment: .leading, spacing: 4) {
                    Text(project.name)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(ExplorerPalette.mist)
                    Text(project.category.title)
                        .font(.system(size: 10))
                        .foregroundStyle(ExplorerPalette.muted)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Text(project.compatibilityStatus.title)
                .font(.system(size: 9, weight: .medium))
                .foregroundStyle(project.compatibilityStatus.tint)
                .lineLimit(1)

            Button {
                selectedProject = project
            } label: {
                Image(systemName: "arrow.up.right.square")
                    .font(.system(size: 13))
                    .foregroundStyle(ExplorerPalette.blue)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Open \(project.name) details")
        }
        .padding(12)
        .background(selectedProjectID == project.id ? ExplorerPalette.blue.opacity(0.08) : Color.black.opacity(0.12),
                    in: RoundedRectangle(cornerRadius: 12))
    }

    private func upcomingExploitsSection(_ catalog: CompatibilityCatalog) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            sectionHeading("Upcoming Hardware Exploits", subtitle: "Public research only; unreleased work is never presented as usable.")
            let entries = catalog.upcomingHardwareExploits ?? []
            if entries.isEmpty {
                Text("No upcoming hardware exploit entries have a verifiable source in this local catalog.")
                    .font(.system(size: 11))
                    .foregroundStyle(ExplorerPalette.muted)
            } else {
                ForEach(entries) { entry in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(entry.name)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(ExplorerPalette.mist)
                        Text("\(entry.releaseStatus) · \(entry.openSourceStatus)")
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundStyle(ExplorerPalette.muted)
                        Text("Chips: \(entry.chipFamilies.isEmpty ? "Unverified" : entry.chipFamilies.joined(separator: ", "))")
                            .font(.system(size: 10))
                            .foregroundStyle(ExplorerPalette.muted)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(Color.black.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding(17)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(ExplorerPalette.border, lineWidth: 1))
    }

    private func catalogSource(_ catalog: CompatibilityCatalog) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            Text("LOCAL DATASET · SCHEMA \(catalog.schemaVersion)")
                .font(.system(size: 9, weight: .semibold, design: .monospaced))
                .tracking(0.8)
                .foregroundStyle(ExplorerPalette.muted)
            Text("Snapshot \(catalog.snapshotDate). \(catalog.releaseHistoryScope)")
                .font(.system(size: 10))
                .foregroundStyle(ExplorerPalette.muted)
                .fixedSize(horizontal: false, vertical: true)
            Link(destination: catalog.releaseHistorySource) {
                Label("Release-history source", systemImage: "link")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(ExplorerPalette.blue)
            }
            Link(destination: catalog.officialReleaseSource) {
                Label("Apple security releases", systemImage: "link")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(ExplorerPalette.blue)
            }
            Text("Beta releases are not present in the source snapshot. Missing project/device/chip records remain unverified and cannot enable Dream.")
                .font(.system(size: 10))
                .foregroundStyle(ExplorerPalette.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(15)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 18))
    }

    private func sectionHeading(_ title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 18, weight: .semibold, design: .rounded))
                .foregroundStyle(ExplorerPalette.mist)
            Text(subtitle)
                .font(.system(size: 11))
                .foregroundStyle(ExplorerPalette.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func errorCard(title: String, message: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: "exclamationmark.triangle.fill")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.orange)
            Text(message)
                .font(.system(size: 11))
                .foregroundStyle(ExplorerPalette.muted)
                .textSelection(.enabled)
        }
        .padding(15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 16))
    }

    private func toggleMajor(_ major: Int) {
        var values = expandedMajors
        if values.contains(major) {
            values.remove(major)
        } else {
            values.insert(major)
        }
        expandedMajorsStorage = values.sorted().map(String.init).joined(separator: ",")
    }

    private func toggleFirmware(_ id: String) {
        var values = expandedFirmwares
        if values.contains(id) {
            values.remove(id)
        } else {
            values.insert(id)
        }
        expandedFirmwaresStorage = values.sorted().joined(separator: ",")
    }

    private func setAllExpanded(_ catalog: CompatibilityCatalog, expanded: Bool) {
        rootExpanded = expanded
        if expanded {
            expandedMajorsStorage = catalog.majorVersions.map(String.init).joined(separator: ",")
            expandedFirmwaresStorage = catalog.firmwares.map(\.id).joined(separator: ",")
        } else {
            expandedMajorsStorage = ""
            expandedFirmwaresStorage = ""
        }
    }

    private func loadCatalog() {
        guard catalog == nil, catalogError == nil else { return }
        do {
            guard let url = Bundle.main.url(forResource: "CompatibilityCatalog", withExtension: "json") else {
                throw CatalogLoadingError.missingResource
            }
            let data = try Data(contentsOf: url)
            catalog = try JSONDecoder().decode(CompatibilityCatalog.self, from: data)
        } catch {
            catalogError = error.localizedDescription
        }
    }

    private func restoreSimulation() {
        guard !savedSimulation.isEmpty else { return }
        do {
            simulation = try JSONDecoder().decode(DreamSimulation.self, from: Data(savedSimulation.utf8))
            if simulation?.status == .running {
                simulation?.status = .cancelled
                simulation?.message = "This is a historical virtual preview; no real operation ran."
                persistSimulation()
            }
        } catch {
            persistenceError = "Saved simulation data is invalid: \(error.localizedDescription)"
        }
    }

    private func persistSimulation() {
        guard let simulation else {
            savedSimulation = ""
            persistenceError = nil
            return
        }
        do {
            let data = try JSONEncoder().encode(simulation)
            savedSimulation = String(decoding: data, as: UTF8.self)
            persistenceError = nil
        } catch {
            persistenceError = error.localizedDescription
        }
    }

    private func clearSimulationRecord() {
        simulation = nil
        persistSimulation()
    }

    private func stageSymbol(for index: Int, simulation: DreamSimulation) -> String {
        if simulation.status == .failed && index == simulation.stageIndex { return "xmark.circle.fill" }
        if simulation.status == .cancelled && index == simulation.stageIndex { return "pause.circle.fill" }
        if index < simulation.stageIndex || simulation.status == .complete { return "checkmark.circle.fill" }
        if index == simulation.stageIndex { return "circle.inset.filled" }
        return "circle"
    }

    private func stageTint(for index: Int, simulation: DreamSimulation) -> Color {
        if simulation.status == .failed && index == simulation.stageIndex { return .red }
        if index <= simulation.stageIndex || simulation.status == .complete { return ExplorerPalette.blue }
        return ExplorerPalette.muted.opacity(0.55)
    }
}

private enum CatalogLoadingError: LocalizedError {
    case missingResource

    var errorDescription: String? {
        switch self {
        case .missingResource: "CompatibilityCatalog.json is missing from the app bundle."
        }
    }
}

private struct ProjectDetailSheet: View {
    let project: ResearchProject
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                ExplorerPalette.midnight.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        VStack(alignment: .leading, spacing: 7) {
                            Text(project.name)
                                .font(.system(size: 28, weight: .semibold, design: .rounded))
                                .foregroundStyle(ExplorerPalette.mist)
                            Text(project.category.title)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(ExplorerPalette.blue)
                            Text(project.description)
                                .font(.system(size: 13))
                                .foregroundStyle(ExplorerPalette.muted)
                        }

                        detailRow("Open-source status", project.openSourceTitle)
                        detailRow("License", project.license)
                        detailRow("Firmware compatibility", project.compatibilityStatus.title)
                        detailRow("Chip compatibility", project.chipFamilies.isEmpty ? "Unverified" : project.chipFamilies.joined(separator: ", "))
                        detailRow("Supported devices", project.supportedDevices.isEmpty ? "Unverified" : project.supportedDevices.joined(separator: ", "))
                        detailRow("Dream States", project.dreamStates.isEmpty ? "Unverified" : project.dreamStates.map(\.title).joined(separator: ", "))
                        detailRow("Root environment", project.rootEnvironment.capitalized)
                        detailRow("Maintenance status", maintenanceStatusTitle(project.maintenanceStatus))
                        detailRow("Upstream relationship", project.upstreamRelationship)
                        detailRow("Last verified", project.verificationDate)
                        detailRow("Lucid integration", integrationAvailabilityTitle(project.operationAvailability))
                        detailRow("Required host", project.requiredHostEnvironment)
                        detailRow("Restart support", project.restartAvailability == "hostOnlyNotInvoked"
                                  ? "Host command documented; not invoked by Lucid"
                                  : "Unavailable in Lucid")

                        if !project.documentedCompatibility.isEmpty {
                            detailList("Upstream compatibility statements", project.documentedCompatibility)
                        }
                        if !project.supportedFunctionality.isEmpty {
                            detailList("Upstream functionality", project.supportedFunctionality)
                        }
                        if !project.requiredDependencies.isEmpty {
                            detailList("Dependencies", project.requiredDependencies)
                        }
                        detailList("Documented interfaces", project.documentedInterfaces)
                        detailList("Verification methods", project.verificationMethods)
                        detailList("Documented reboot interface", [project.documentedRebootInterface])

                        Text("No jailbreak, customization, MobileGestalt write, respring, reboot, or external-host operation is executed by Lucid. Use the upstream project's own documentation and application.")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(.orange)
                            .fixedSize(horizontal: false, vertical: true)
                            .padding(13)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.orange.opacity(0.08), in: RoundedRectangle(cornerRadius: 14))

                        detailList("Known limitations", project.limitations)

                        if let url = project.officialURL {
                            Link(destination: url) {
                                Label(project.repositoryURL == nil ? "Official project page" : "Official repository",
                                      systemImage: "arrow.up.right.square")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundStyle(ExplorerPalette.midnight)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 48)
                                    .background(ExplorerPalette.mist, in: RoundedRectangle(cornerRadius: 14))
                            }
                        } else {
                            Text("No verified official repository link is available.")
                                .font(.system(size: 11))
                                .foregroundStyle(ExplorerPalette.muted)
                        }

                        if let releaseURL = project.releaseURL {
                            Link("Release page", destination: releaseURL)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(ExplorerPalette.blue)
                        }
                        if let sourceURL = project.sourceURL {
                            Link("Upstream documentation", destination: sourceURL)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(ExplorerPalette.blue)
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Project details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundStyle(ExplorerPalette.blue)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    private func detailRow(_ title: String, _ value: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(title)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(ExplorerPalette.muted)
            Spacer(minLength: 10)
            Text(value)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(ExplorerPalette.mist)
                .multilineTextAlignment(.trailing)
        }
        .padding(12)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 12))
    }

    private func detailList(_ title: String, _ values: [String]) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(ExplorerPalette.mist)
            ForEach(values, id: \.self) { value in
                Text("• \(value)")
                    .font(.system(size: 11))
                    .foregroundStyle(ExplorerPalette.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(13)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(ExplorerPalette.surface, in: RoundedRectangle(cornerRadius: 14))
    }

    private func integrationAvailabilityTitle(_ value: String) -> String {
        switch value {
        case "hostOnly": "Unavailable in Lucid · requires host computer"
        case "standaloneApp": "Unavailable in Lucid · separate iOS app"
        case "researchOnly": "Unavailable in Lucid · research proof of concept"
        case "integrated": "Integrated"
        default: "Unavailable · no verified integration"
        }
    }

    private func maintenanceStatusTitle(_ value: String) -> String {
        switch value {
        case "maintained": "Maintained (verified)"
        case "archived": "Archived"
        case "notAssessed": "Not assessed"
        default: "Unverified"
        }
    }
}
