import Combine
import SwiftUIKit
import SwiftUI

@MainActor
final class AppearanceStore: ObservableObject {
    struct ThemeOption: Identifiable {
        let id: String
        let nameKey: String
        let make: (any Scale) -> any Theme

        var name: String {
            DSLocalizedString(nameKey)
        }
    }

    struct ScaleOption: Identifiable {
        let id: String
        let nameKey: String
        let value: any Scale

        var name: String {
            DSLocalizedString(nameKey)
        }
    }

    let themeOptions: [ThemeOption] = [
        ThemeOption(id: "standard", nameKey: "appearance.theme.standard", make: { StandardTheme(scale: $0) }),
        ThemeOption(id: "paper", nameKey: "appearance.theme.paper", make: { PaperTheme(scale: $0) }),
        ThemeOption(id: "colorful", nameKey: "appearance.theme.colorful", make: { ColorfulTheme(scale: $0) }),
        ThemeOption(id: "washi", nameKey: "appearance.theme.washi", make: { WashiTheme(scale: $0) }),
        ThemeOption(id: "sumi", nameKey: "appearance.theme.sumi", make: { SumiTheme(scale: $0) }),
        ThemeOption(id: "sepia", nameKey: "appearance.theme.sepia", make: { SepiaTheme(scale: $0) }),
        ThemeOption(id: "felt", nameKey: "appearance.theme.felt", make: { FeltTheme(scale: $0) }),
        ThemeOption(id: "market", nameKey: "appearance.theme.market", make: { MarketTheme(scale: $0) })
    ]

    let scaleOptions: [ScaleOption] = [
        ScaleOption(id: "compact", nameKey: "appearance.scale.compact", value: CompactScale()),
        ScaleOption(id: "balanced", nameKey: "appearance.scale.balanced", value: BalancedScale()),
        ScaleOption(id: "mega", nameKey: "appearance.scale.mega", value: MegaScale())
    ]

    @Published var selectedThemeId: String
    @Published var selectedScaleId: String

    init(selectedThemeId: String = "paper", selectedScaleId: String = "balanced") {
        self.selectedThemeId = selectedThemeId
        self.selectedScaleId = selectedScaleId
    }

    var selectedScale: any Scale {
        scaleOptions.first(where: { $0.id == selectedScaleId })?.value ?? BalancedScale()
    }

    var selectedTheme: any Theme {
        themeOptions.first(where: { $0.id == selectedThemeId })?.make(selectedScale) ?? StandardTheme(scale: selectedScale)
    }

    var selectedThemeName: String {
        themeOptions.first(where: { $0.id == selectedThemeId })?.name ?? "Standard"
    }

    var selectedScaleName: String {
        scaleOptions.first(where: { $0.id == selectedScaleId })?.name ?? "Balanced"
    }

    func selectTheme(id: String) {
        selectedThemeId = id
    }

    func selectScale(id: String) {
        selectedScaleId = id
    }
}

struct ContentView: View {
    enum ComponentCatalogItem: String, CaseIterable, Identifiable {
        case card
        case banner
        case nudge
        case tabGroup
        case filter
        case progressIndicator
        case toolTip
        case speechBubble
        case button
        case toggle
        case textField
        case progressView
        case picker
        case slider
        case stepper
        case label
        case navigationLink
        case essentials

        var id: String { rawValue }

        var titleKey: String {
            switch self {
            case .card: return "component.card.title"
            case .banner: return "component.banner.title"
            case .nudge: return "component.nudge.title"
            case .tabGroup: return "component.tabgroup.title"
            case .filter: return "component.filter.title"
            case .progressIndicator: return "component.progress-indicator.title"
            case .toolTip: return "component.tooltip.title"
            case .speechBubble: return "component.speech-bubble.title"
            case .button: return "component.button.title"
            case .toggle: return "component.toggle.title"
            case .textField: return "component.textfield.title"
            case .progressView: return "component.progressview.title"
            case .picker: return "component.picker.title"
            case .slider: return "component.slider.title"
            case .stepper: return "component.stepper.title"
            case .label: return "component.label.title"
            case .navigationLink: return "component.navigation-link.title"
            case .essentials: return "component.essentials.title"
            }
        }

        var subtitleKey: String {
            switch self {
            case .card: return "component.card.subtitle"
            case .banner: return "component.banner.subtitle"
            case .nudge: return "component.nudge.subtitle"
            case .tabGroup: return "component.tabgroup.subtitle"
            case .filter: return "component.filter.subtitle"
            case .progressIndicator: return "component.progress-indicator.subtitle"
            case .toolTip: return "component.tooltip.subtitle"
            case .speechBubble: return "component.speech-bubble.subtitle"
            case .button: return "component.button.subtitle"
            case .toggle: return "component.toggle.subtitle"
            case .textField: return "component.textfield.subtitle"
            case .progressView: return "component.progressview.subtitle"
            case .picker: return "component.picker.subtitle"
            case .slider: return "component.slider.subtitle"
            case .stepper: return "component.stepper.subtitle"
            case .label: return "component.label.subtitle"
            case .navigationLink: return "component.navigation-link.subtitle"
            case .essentials: return "component.essentials.subtitle"
            }
        }

        var symbol: String {
            switch self {
            case .card: return "rectangle.stack"
            case .banner: return "exclamationmark.bubble"
            case .nudge: return "lightbulb.max"
            case .tabGroup: return "rectangle.split.3x1"
            case .filter: return "line.3.horizontal.decrease.circle"
            case .progressIndicator: return "gauge.with.needle"
            case .toolTip: return "text.bubble"
            case .speechBubble: return "bubble.left.and.bubble.right"
            case .button: return "capsule"
            case .toggle: return "switch.2"
            case .textField: return "textbox"
            case .progressView: return "chart.bar"
            case .picker: return "list.bullet.rectangle"
            case .slider: return "slider.horizontal.3"
            case .stepper: return "plus.forwardslash.minus"
            case .label: return "tag"
            case .navigationLink: return "arrowshape.turn.up.right"
            case .essentials: return "square.grid.2x2"
            }
        }
    }

    @Environment(\.theme) private var theme
    @State private var path = DemoLaunchOptions.screens

    var body: some View {
        ZStack {
            theme.colors.background.canvas
                .surfaceTexture(theme.colors.texture.surface, cornerRadius: 0)
                .ignoresSafeArea()

            NavigationStack(path: $path) {
                List {
                    Section(DSLocalizedString("content.components.section")) {
                        ForEach(ComponentCatalogItem.allCases) { item in
                            NavigationLink(value: item) {
                                HStack(spacing: 12) {
                                    Image(systemName: item.symbol)
                                        .frame(width: 24)
                                        .foregroundStyle(theme.colors.icon.primary)
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(DSLocalizedString(item.titleKey))
                                            .font(.headline)
                                            .foregroundStyle(theme.colors.text.primary)
                                        Text(DSLocalizedString(item.subtitleKey))
                                            .font(.caption)
                                            .foregroundStyle(theme.colors.text.secondary)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                            .listRowBackground(theme.colors.surface.primary)
                        }
                    }
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(.hidden)
                .background(theme.colors.background.canvas)
                .foregroundStyle(theme.colors.text.primary)
                .navigationTitle(Text(DSLocalizedString("content.navigation.title")))
                .navigationDestination(for: ComponentCatalogItem.self) { item in
                    ComponentDemoScreen(item: item)
                }
                .toolbar {
                    ToolbarItem {
                        AppearanceMenu()
                    }
                }
                .toolbarTitleDisplayMode(.inline)
                .toolbarBackground(theme.colors.background.canvas, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
            }
        }
    }
}

private struct ComponentDemoScreen: View {
    let item: ContentView.ComponentCatalogItem

    @Environment(\.theme) private var theme

    var body: some View {
        ZStack {
            theme.colors.background.canvas
                .surfaceTexture(theme.colors.texture.surface, cornerRadius: 0)
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    switch item {
                    case .card:
                        CardDemoSection()
                    case .banner:
                        BannerDemoSection()
                    case .nudge:
                        NudgeDemoSection()
                    case .tabGroup:
                        TabGroupDemoSection()
                    case .filter:
                        FilterDemoSection()
                    case .progressIndicator:
                        ProgressIndicatorDemoSection()
                    case .toolTip:
                        ToolTipDemoSection()
                    case .speechBubble:
                        SpeechBubbleDemoSection()
                    case .button:
                        ButtonDemoSection()
                    case .toggle:
                        ToggleDemoSection()
                    case .textField:
                        TextFieldDemoSection()
                    case .progressView:
                        NativeProgressViewDemoSection()
                    case .picker:
                        PickerDemoSection()
                    case .slider:
                        SliderDemoSection()
                    case .stepper:
                        StepperDemoSection()
                    case .label:
                        LabelDemoSection()
                    case .navigationLink:
                        NavigationLinkDemoSection()
                    case .essentials:
                        MergedComponentsDemoSection()
                    }
                }
                .padding(20)
                .padding(.top, 40)
            }
        }
        .navigationTitle(Text(DSLocalizedString(item.titleKey)))
        .toolbar {
            ToolbarItem {
                AppearanceMenu()
            }
        }
        .toolbarTitleDisplayMode(.inline)
        .toolbarBackground(theme.colors.background.canvas, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}

private struct ProgressIndicatorDemoSection: View {
    private static func makeProgressStream() -> AsyncStream<Double> {
        AsyncStream { continuation in
            Task {
                for index in 0...20 {
                    continuation.yield(Double(index) / 20.0)
                    try? await Task.sleep(for: .milliseconds(140))
                }
                continuation.finish()
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.progress-indicator.minimal.section"))
                .font(.headline)

            ProgressIndicator(progressStream: Self.makeProgressStream()) {
                Text(DSLocalizedString("demo.progress-indicator.minimal.label"))
            }
            .progressIndicatorStyle(.minimal)

            Text(DSLocalizedString("demo.progress-indicator.ring.section"))
                .font(.headline)
                .padding(.top, 8)

            ProgressIndicator(progressStream: Self.makeProgressStream()) {
                Text(DSLocalizedString("demo.progress-indicator.ring.label"))
            }
            .progressIndicatorStyle(.ring)

            Text(DSLocalizedString("demo.progress-indicator.indeterminate.section"))
                .font(.headline)
                .padding(.top, 8)

            ProgressIndicator(isIndeterminate: true) {
                Text(DSLocalizedString("demo.progress-indicator.indeterminate.label"))
            }
            .progressIndicatorStyle(.minimal)
        }
    }
}

private struct ToolTipDemoSection: View {
    @State private var showMinimal = true
    @State private var showBubble = true

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.tooltip.minimal.section"))
                .font(.headline)

            ToolTip(isVisible: $showMinimal, placement: .top) {
                Button(DSLocalizedString("demo.tooltip.host")) {}
                    .buttonStyle(.secondary)
            } label: {
                Text(DSLocalizedString("demo.tooltip.minimal.label"))
            }
            .toolTipStyle(.minimal)

            Button(showMinimal ? "action.hide" : "action.show") {
                showMinimal.toggle()
            }
            .buttonStyle(.ghost)

            Text(DSLocalizedString("demo.tooltip.bubble.section"))
                .font(.headline)
                .padding(.top, 8)

            ToolTip(isVisible: $showBubble, placement: .bottom) {
                Button(DSLocalizedString("demo.tooltip.host")) {}
                    .buttonStyle(.primary)
            } label: {
                Text(DSLocalizedString("demo.tooltip.bubble.label"))
            }
            .toolTipStyle(.bubble)

            Button(showBubble ? "action.hide" : "action.show") {
                showBubble.toggle()
            }
            .buttonStyle(.ghost)
        }
    }
}

private struct SpeechBubbleDemoSection: View {
    @State private var showTyping = true

    private var timestampText: String {
        DSLocalizedString("demo.speech-bubble.timestamp")
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.speech-bubble.minimal.section"))
                .font(.headline)

            SpeechBubble(sender: .incoming, text: DSLocalizedString("demo.speech-bubble.incoming")) {
                Circle()
                    .fill(.secondary)
                    .frame(width: 28, height: 28)
            } timestamp: {
                Text(timestampText)
            }
            .speechBubbleStyle(.minimal)

            SpeechBubble(sender: .outgoing, text: DSLocalizedString("demo.speech-bubble.outgoing")) {
                Circle()
                    .fill(.secondary)
                    .frame(width: 28, height: 28)
            } timestamp: {
                Text(timestampText)
            }
            .speechBubbleStyle(.minimal)

            Text(DSLocalizedString("demo.speech-bubble.capsule.section"))
                .font(.headline)
                .padding(.top, 8)

            SpeechBubble(
                sender: .incoming,
                text: DSLocalizedString("demo.speech-bubble.typewriter"),
                isTyping: showTyping,
                typewriter: true
            )
            .speechBubbleStyle(.capsule)

            Button(showTyping ? "action.hide" : "action.show") {
                showTyping.toggle()
            }
            .buttonStyle(.ghost)
        }
    }
}

private struct TabGroupDemoSection: View {
    @State private var selectedMinimalTab = "overview"
    @State private var selectedSegmentedTab = "overview"

    private let tabs: [TabItem] = [
        TabItem(id: "overview", title: DSLocalizedString("demo.tabgroup.tab.overview"), symbol: "square.grid.2x2"),
        TabItem(id: "activity", title: DSLocalizedString("demo.tabgroup.tab.activity"), symbol: "waveform.path.ecg"),
        TabItem(id: "settings", title: DSLocalizedString("demo.tabgroup.tab.settings"), symbol: "gearshape")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.tabgroup.minimal.section"))
                .font(.headline)

            TabGroup(
                selection: $selectedMinimalTab,
                tabs: tabs,
                contentLoader: { _ in
                    try? await Task.sleep(for: .milliseconds(450))
                }
            ) { tab in
                Text(verbatim: DSLocalizedString("demo.tabgroup.content", arguments: [tab.title]))
            }
            .tabGroupStyle(.minimal)

            Text(DSLocalizedString("demo.tabgroup.segmented.section"))
                .font(.headline)
                .padding(.top, 8)

            TabGroup(
                selection: $selectedSegmentedTab,
                tabs: tabs,
                contentLoader: { _ in
                    try? await Task.sleep(for: .milliseconds(600))
                }
            ) { tab in
                Text(verbatim: DSLocalizedString("demo.tabgroup.content", arguments: [tab.title]))
            }
            .tabGroupStyle(.segmented)
        }
    }
}

private struct FilterDemoSection: View {
    @State private var minimalSelection: Set<String> = ["popular"]
    @State private var pillSelection: Set<String> = ["new"]

    private let options: [FilterOption] = [
        FilterOption(id: "popular", title: DSLocalizedString("demo.filter.option.popular")),
        FilterOption(id: "new", title: DSLocalizedString("demo.filter.option.new")),
        FilterOption(id: "sale", title: DSLocalizedString("demo.filter.option.sale")),
        FilterOption(id: "local", title: DSLocalizedString("demo.filter.option.local")),
        FilterOption(id: "eco", title: DSLocalizedString("demo.filter.option.eco")),
        FilterOption(id: "limited", title: DSLocalizedString("demo.filter.option.limited"))
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.filter.minimal.section"))
                .font(.headline)

            Filter(
                selection: $minimalSelection,
                options: options,
                optionsLoader: {
                    try? await Task.sleep(for: .milliseconds(400))
                    return options
                }
            )
            .filterStyle(.minimal)

            Text(DSLocalizedString("demo.filter.pill.section"))
                .font(.headline)
                .padding(.top, 8)

            Filter(
                selection: $pillSelection,
                options: options,
                optionsLoader: {
                    try? await Task.sleep(for: .milliseconds(550))
                    return options
                }
            )
            .filterStyle(.pill)
        }
    }
}

private struct AppearanceMenu: View {
    @EnvironmentObject private var appearance: AppearanceStore
    @Environment(\.theme) private var theme

    @ViewBuilder
    private var themeSection: some View {
        Section(DSLocalizedString("appearance.menu.section.theme")) {
            ForEach(appearance.themeOptions) { option in
                Button {
                    appearance.selectTheme(id: option.id)
                } label: {
                    optionRow(name: option.name, selected: appearance.selectedThemeId == option.id)
                }
            }
        }
    }

    @ViewBuilder
    private var scaleSection: some View {
        Section(DSLocalizedString("appearance.menu.section.scale")) {
            ForEach(appearance.scaleOptions) { option in
                Button {
                    appearance.selectScale(id: option.id)
                } label: {
                    optionRow(name: option.name, selected: appearance.selectedScaleId == option.id)
                }
            }
        }
    }

    @ViewBuilder
    private func optionRow(name: String, selected: Bool) -> some View {
        HStack {
            Text(name)
                .foregroundStyle(theme.colors.text.primary)
            Spacer(minLength: 8)
            if selected {
                Image(systemName: "checkmark")
                    .foregroundStyle(theme.colors.icon.primary)
            }
        }
    }

    var body: some View {
        Menu {
            themeSection
            scaleSection
        } label: {
            Image(systemName: "paintpalette.fill")
                .font(.body.weight(.semibold))
                .foregroundStyle(theme.colors.icon.primary)
                .padding(4)
        }
        .menuStyle(.button)
        .accessibilityLabel(DSLocalizedString("appearance.menu.accessibility.label"))
        .accessibilityValue("\(appearance.selectedThemeName), \(appearance.selectedScaleName)")
    }
}

private struct CardDemoSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.card.minimal.section"))
                .font(.headline)

            Card {
                Text(DSLocalizedString("demo.card.minimal.title"))
                    .font(.headline)
            } content: {
                Text(DSLocalizedString("demo.card.minimal.body"))
            } footer: {
                Button(DSLocalizedString("demo.card.minimal.action")) {}
                    .buttonStyle(.ghost)
            }
            .cardStyle(.minimal)

            Text(DSLocalizedString("demo.card.elevated.section"))
                .font(.headline)
                .padding(.top, 8)

            Card(loader: {
                try? await Task.sleep(for: .seconds(0.6))
            }) {
                Text(DSLocalizedString("demo.card.elevated.title"))
                    .font(.headline)
            } content: {
                Text(DSLocalizedString("demo.card.elevated.body"))
            } footer: {
                HStack {
                    Button(DSLocalizedString("button.primary")) {}
                        .buttonStyle(.primary)
                    Button(DSLocalizedString("button.secondary")) {}
                        .buttonStyle(.secondary)
                }
            }
            .cardStyle(.elevated)
        }
    }
}

private struct BannerDemoSection: View {
    @State private var showInfoInline = true
    @State private var showSuccessInline = true
    @State private var showWarningPill = true
    @State private var showDangerPill = true

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.banner.inline.section"))
                .font(.headline)

            Banner(
                isVisible: $showInfoInline,
                intent: InfoBannerIntent()
            ) {
                Image(systemName: "info.circle.fill")
            } message: {
                Text(DSLocalizedString("demo.banner.inline.info.message"))
            } action: {
                Button(DSLocalizedString("action.hide")) { showInfoInline = false }
                    .buttonStyle(.ghost)
            }
            .bannerStyle(.inline)

            Banner(
                isVisible: $showSuccessInline,
                intent: SuccessBannerIntent()
            ) {
                Image(systemName: "checkmark.seal.fill")
            } message: {
                Text(DSLocalizedString("demo.banner.inline.success.message"))
            } action: {
                Button(DSLocalizedString("action.hide")) { showSuccessInline = false }
                    .buttonStyle(.ghost)
            }
            .bannerStyle(.inline)

            Text(DSLocalizedString("demo.banner.pill.section"))
                .font(.headline)
                .padding(.top, 8)

            Banner(
                isVisible: $showWarningPill,
                intent: WarningBannerIntent()
            ) {
                Image(systemName: "exclamationmark.triangle.fill")
            } message: {
                Text(DSLocalizedString("demo.banner.pill.warning.message"))
            } action: {
                Button(DSLocalizedString("action.hide")) { showWarningPill = false }
                    .buttonStyle(.ghost)
            }
            .bannerStyle(.pill)

            Banner(
                isVisible: $showDangerPill,
                intent: DangerBannerIntent()
            ) {
                Image(systemName: "xmark.octagon.fill")
            } message: {
                Text(DSLocalizedString("demo.banner.pill.danger.message"))
            } action: {
                Button(DSLocalizedString("action.hide")) { showDangerPill = false }
                    .buttonStyle(.ghost)
            }
            .bannerStyle(.pill)

            Button(DSLocalizedString("demo.banner.reset")) {
                showInfoInline = true
                showSuccessInline = true
                showWarningPill = true
                showDangerPill = true
            }
            .buttonStyle(.secondary)
            .padding(.top, 4)
        }
    }
}

private struct ButtonDemoSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.button.filled.section"))
                .font(.headline)

            HStack(spacing: 10) {
                Button(DSLocalizedString("button.primary")) {}
                    .buttonStyle(.primary)
                Button(DSLocalizedString("button.secondary")) {}
                    .buttonStyle(.secondary)
            }

            Text(DSLocalizedString("demo.button.feedback.section"))
                .font(.headline)
                .padding(.top, 8)

            HStack(spacing: 10) {
                Button(DSLocalizedString("button.danger")) {}
                    .buttonStyle(.danger)
                Button(DSLocalizedString("button.ghost")) {}
                    .buttonStyle(.ghost)
            }

            Text(DSLocalizedString("demo.button.disabled.section"))
                .font(.headline)
                .padding(.top, 8)

            HStack(spacing: 10) {
                Button(DSLocalizedString("button.primary")) {}
                    .buttonStyle(.primary)
                    .disabled(true)
                Button(DSLocalizedString("button.danger")) {}
                    .buttonStyle(.danger)
                    .disabled(true)
            }
        }
    }
}

private struct ToggleDemoSection: View {
    @State private var isAirplaneModeOn = true
    @State private var isMarketingEnabled = false
    @State private var isBiometricEnabled = true

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.toggle.switch.section"))
                .font(.headline)

            Toggle(DSLocalizedString("demo.toggle.switch.airplane"), isOn: $isAirplaneModeOn)
                .toggleStyle(SwiftUI.SwitchToggleStyle())

            Toggle(DSLocalizedString("demo.toggle.switch.marketing"), isOn: $isMarketingEnabled)
                .toggleStyle(SwiftUI.SwitchToggleStyle())

            Text(DSLocalizedString("demo.toggle.checkbox.section"))
                .font(.headline)
                .padding(.top, 8)

            Toggle(DSLocalizedString("demo.toggle.checkbox.biometric"), isOn: $isBiometricEnabled)
                .toggleStyle(.checkbox)

            Toggle(DSLocalizedString("demo.toggle.checkbox.disabled"), isOn: .constant(true))
                .toggleStyle(.checkbox)
                .disabled(true)
        }
    }
}

private struct TextFieldDemoSection: View {
    @State private var outlinedText = ""
    @State private var underlinedText = ""
    @State private var filledText = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.textfield.outlined.section"))
                .font(.headline)

            TextField(DSLocalizedString("demo.textfield.placeholder.name"), text: $outlinedText)
                .textFieldStyle(.outlined)

            Text(DSLocalizedString("demo.textfield.underlined.section"))
                .font(.headline)
                .padding(.top, 8)

            TextField(DSLocalizedString("demo.textfield.placeholder.email"), text: $underlinedText)
                .textFieldStyle(.underlined)

            Text(DSLocalizedString("demo.textfield.filled.section"))
                .font(.headline)
                .padding(.top, 8)

            TextField(DSLocalizedString("demo.textfield.placeholder.company"), text: $filledText)
                .textFieldStyle(.filled)

            TextField(DSLocalizedString("demo.textfield.placeholder.disabled"), text: .constant(""))
                .textFieldStyle(.filled)
                .disabled(true)
        }
    }
}

private struct NativeProgressViewDemoSection: View {
    @State private var progress: Double = 0.62

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.progressview.bar.section"))
                .font(.headline)

            ProgressView(value: progress, total: 1.0) {
                Text(DSLocalizedString("demo.progressview.bar.label"))
            } currentValueLabel: {
                Text("\(Int(progress * 100))%")
            }
            .progressViewStyle(.bar)

            Slider(value: $progress, in: 0...1)

            Text(DSLocalizedString("demo.progressview.circular.section"))
                .font(.headline)
                .padding(.top, 8)

            HStack(spacing: 20) {
                ProgressView {
                    Text(DSLocalizedString("demo.progressview.circular.sync"))
                }
                .progressViewStyle(SwiftUI.CircularProgressViewStyle())

                ProgressView {
                    Text(DSLocalizedString("demo.progressview.circular.upload"))
                }
                .progressViewStyle(SwiftUI.CircularProgressViewStyle())
                .tint(.orange)
            }
        }
    }
}

private struct PickerDemoSection: View {
    @Environment(\.theme) private var theme

    @State private var selectedTeam = "design"
    @State private var selectedPriority = "normal"

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.picker.dropdown.section"))
                .font(.headline)

            Picker(DSLocalizedString("demo.picker.team.label"), selection: $selectedTeam) {
                Text(DSLocalizedString("demo.picker.team.design")).tag("design")
                Text(DSLocalizedString("demo.picker.team.ios")).tag("ios")
                Text(DSLocalizedString("demo.picker.team.backend")).tag("backend")
            }
            .pickerStyle(.dropdown)
            .tint(theme.colors.fill.primary)

            Text(DSLocalizedString("demo.picker.secondary.section"))
                .font(.headline)
                .padding(.top, 8)

            Picker(DSLocalizedString("demo.picker.priority.label"), selection: $selectedPriority) {
                Text(DSLocalizedString("demo.picker.priority.low")).tag("low")
                Text(DSLocalizedString("demo.picker.priority.normal")).tag("normal")
                Text(DSLocalizedString("demo.picker.priority.high")).tag("high")
            }
            .pickerStyle(.dropdown)
            .tint(theme.colors.fill.secondary)
        }
    }
}

private struct SliderDemoSection: View {
    @State private var trackValue = 0.35
    @State private var segmentedValue = 0.7

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.slider.track.section"))
                .font(.headline)

            DSSlider(value: $trackValue, in: 0...1)
                .dsSliderStyle(.track)

            Text(DSLocalizedString("demo.slider.segmented.section"))
                .font(.headline)
                .padding(.top, 8)

            DSSlider(value: $segmentedValue, in: 0...1)
                .dsSliderStyle(.segmented)
        }
    }
}

private struct StepperDemoSection: View {
    @State private var inlineValue = 2
    @State private var segmentedValue = 6

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.stepper.inline.section"))
                .font(.headline)

            DSStepper(value: $inlineValue, in: 0...10) {
                Text(DSLocalizedString("demo.stepper.inline.label"))
            }
            .dsStepperStyle(.inline)

            Text(DSLocalizedString("demo.stepper.segmented.section"))
                .font(.headline)
                .padding(.top, 8)

            DSStepper(value: $segmentedValue, in: 0...12) {
                Text(DSLocalizedString("demo.stepper.segmented.label"))
            }
            .dsStepperStyle(.segmented)
        }
    }
}

private struct LabelDemoSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.label.icon-leading.section"))
                .font(.headline)

            Label(DSLocalizedString("demo.label.item.approved"), systemImage: "checkmark.seal.fill")
                .labelStyle(.iconLeading)

            Label(DSLocalizedString("demo.label.item.warning"), systemImage: "exclamationmark.triangle.fill")
                .labelStyle(.iconLeading)

            Text(DSLocalizedString("demo.label.icon-trailing.section"))
                .font(.headline)
                .padding(.top, 8)

            Label(DSLocalizedString("demo.label.item.sync"), systemImage: "arrow.triangle.2.circlepath")
                .labelStyle(.iconTrailing)

            Label(DSLocalizedString("demo.label.item.offline"), systemImage: "icloud.slash")
                .labelStyle(.iconTrailing)

            Text(DSLocalizedString("demo.label.stacked.section"))
                .font(.headline)
                .padding(.top, 8)

            HStack(spacing: 16) {
                Label(DSLocalizedString("demo.label.item.design"), systemImage: "paintpalette.fill")
                    .labelStyle(.stacked)
                Label(DSLocalizedString("demo.label.item.ios"), systemImage: "iphone")
                    .labelStyle(.stacked)
                Label(DSLocalizedString("demo.label.item.backend"), systemImage: "server.rack")
                    .labelStyle(.stacked)
            }
        }
    }
}

private struct NavigationLinkDemoSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.navigation-link.row.section"))
                .font(.headline)

            DSNavigationLink {
                Text(DSLocalizedString("demo.navigation-link.destination.profile"))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding()
                    .navigationTitle(Text(DSLocalizedString("demo.navigation-link.destination.profile.title")))
            } label: {
                Text(DSLocalizedString("demo.navigation-link.row.profile"))
            }
            .dsNavigationLinkStyle(RowNavigationLinkStyle())

            DSNavigationLink {
                Text(DSLocalizedString("demo.navigation-link.destination.settings"))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding()
                    .navigationTitle(Text(DSLocalizedString("demo.navigation-link.destination.settings.title")))
            } label: {
                Text(DSLocalizedString("demo.navigation-link.row.settings"))
            }
            .dsNavigationLinkStyle(RowNavigationLinkStyle())

            Text(DSLocalizedString("demo.navigation-link.card.section"))
                .font(.headline)
                .padding(.top, 8)

            DSNavigationLink {
                Text(DSLocalizedString("demo.navigation-link.destination.analytics"))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding()
                    .navigationTitle(Text(DSLocalizedString("demo.navigation-link.destination.analytics.title")))
            } label: {
                Text(DSLocalizedString("demo.navigation-link.card.analytics"))
            }
            .dsNavigationLinkStyle(CardNavigationLinkStyle())

            DSNavigationLink {
                Text(DSLocalizedString("demo.navigation-link.destination.billing"))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding()
                    .navigationTitle(Text(DSLocalizedString("demo.navigation-link.destination.billing.title")))
            } label: {
                Text(DSLocalizedString("demo.navigation-link.card.billing"))
            }
            .dsNavigationLinkStyle(CardNavigationLinkStyle())
        }
    }
}

private struct NudgeDemoSection: View {
    @State private var showMinimal = true
    @State private var showFloating = true
    @State private var impressionCount = 0

    private var impressionsText: String {
        DSLocalizedString("demo.nudge.impressions", arguments: [impressionCount])
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(DSLocalizedString("demo.nudge.minimal.section"))
                .font(.headline)

            HStack {
                Nudge(isPresented: $showMinimal, placement: .top) {
                    Text(DSLocalizedString("demo.nudge.minimal.message"))
                }
                .nudgeStyle(.minimal)

                Spacer(minLength: 0)
            }

            Button(showMinimal ? "action.hide" : "action.show") {
                showMinimal.toggle()
            }
            .buttonStyle(.secondary)

            Text(DSLocalizedString("demo.nudge.floating.section"))
                .font(.headline)
                .padding(.top, 8)

            HStack {
                Nudge(
                    isPresented: $showFloating,
                    placement: .trailing,
                    onImpression: {
                        await MainActor.run {
                            impressionCount += 1
                        }
                    }
                ) {
                    Text(DSLocalizedString("demo.nudge.floating.message"))
                }
                .nudgeStyle(.floating)

                Spacer(minLength: 0)
            }

            Button(showFloating ? "action.hide" : "action.show") {
                showFloating.toggle()
            }
            .buttonStyle(.secondary)

            Text(impressionsText)
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 4)
        }
    }
}

/// The components that came over from DailyGrind's Core and psion-core.
private struct MergedComponentsDemoSection: View {
    @State private var name = ""
    @State private var furigana = true
    @State private var romaji = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            DSLabel.headline("Headline")
            DSLabel.title("Title")
            DSLabel.body("Body text in the theme's body font.")
            DSLabel.caption("Caption")

            DSButton("Primary") {}
            HStack {
                DSButton("Secondary", kind: .secondary, size: .small) {}
                DSButton("Accent", kind: .accent, size: .small) {}
                DSButton("Delete", kind: .destructive, size: .small) {}
            }
            HStack {
                DSButton("Outlined", kind: .outlined) {}
                DSButton("Text", kind: .text) {}
                DSButton("Saving", isLoading: true) {}
            }
            HStack {
                ToggleButton("Furigana", systemImage: "textformat", isOn: $furigana)
                ToggleButton("Romaji", systemImage: "character", isOn: $romaji)
            }
            HStack {
                Icon.success()
                Icon.error()
                Icon.warning()
                Icon.info()
            }
            InputField(
                "Name", placeholder: "Your name", text: $name,
                validationState: name.isEmpty ? .normal : .success,
                message: name.isEmpty ? nil : "Looks good")
            ProgressDisplay(current: 3, total: 10, label: "Chapter progress")
            Card {
                DSLabel.body("A card cut from the theme's sheet.")
            }
            .cardStyle(.paper)
        }
    }
}
