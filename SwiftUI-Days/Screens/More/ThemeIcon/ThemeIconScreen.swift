import SwiftUI

struct ThemeIconScreen: View {
    @Environment(AppSettings.self) private var appSettings
    @State private var iconViewModel: IconViewModel

    init(analytics: AnalyticsService) {
        _iconViewModel = .init(initialValue: IconViewModel(analytics: analytics))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                themePickerView
                iconsGridView
                    .animation(.default, value: iconViewModel.currentAppIcon)
            }
            .padding()
        }
        .scrollBounceBehavior(.basedOnSize)
        .navigationTitle(.appThemeAndIcon)
        .navigationBarTitleDisplayMode(.inline)
        .trackScreen(.themeIcon)
    }
}

extension ThemeIconScreen {
    enum IconVariant: String, CaseIterable {
        case primary = "AppIcon1"
        case one = "AppIcon2"
        case two = "AppIcon3"
        case three = "AppIcon4"
        case four = "AppIcon5"
        case five = "AppIcon6"
        case six = "AppIcon7"

        /// Название альтернативной иконки, для дефолтной иконки всегда `nil`
        var alternateName: String? {
            switch self {
            case .primary: nil
            default: rawValue
            }
        }

        /// Уменьшенная картинка (обычный ассет) для отображения в списке
        var listImage: Image {
            Image("\(rawValue)Small")
        }

        @MainActor
        var isSelected: Bool {
            alternateName == UIApplication.shared.alternateIconName
        }

        @MainActor
        var accessibilityLabel: String {
            let isSelectedText = isSelected ? String(localized: .selected) : String(localized: .notSelected)
            switch self {
            case .primary:
                return String(localized: .primaryIcon) + ", " + isSelectedText
            default:
                return String(localized: .variant(variantNumber)) + ", " + isSelectedText
            }
        }

        init(name: String?) {
            self = IconVariant(rawValue: name ?? "") ?? .primary
        }

        private var variantNumber: Int {
            switch self {
            case .primary: 1
            case .one: 2
            case .two: 3
            case .three: 4
            case .four: 5
            case .five: 6
            case .six: 7
            }
        }
    }
}

private extension ThemeIconScreen {
    var themePickerView: some View {
        HStack(spacing: 12) {
            SectionTitleView(String(localized: .appTheme))
                .accessibilityHidden(true)
            Picker(
                .appTheme,
                selection: .init(
                    get: { appSettings.appTheme },
                    set: { appSettings.appTheme = $0 }
                )
            ) {
                ForEach(AppTheme.allCases) {
                    Text($0.title).tag($0)
                }
            }
            .accessibilityAddTraits(.isButton)
            .accessibilityIdentifier("appThemePicker")
        }
    }

    var iconsGridView: some View {
        VStack(spacing: 16) {
            SectionTitleView(String(localized: .appIcon))
            LazyVGrid(
                columns: [GridItem(.adaptive(minimum: 65), spacing: 32, alignment: .leading)],
                spacing: 32
            ) {
                ForEach(IconVariant.allCases, id: \.self) { icon in
                    Button {
                        Task { await iconViewModel.setIcon(icon) }
                    } label: {
                        makeView(for: icon)
                    }
                    .accessibilityLabel(Text(icon.accessibilityLabel))
                }
            }
            .accessibilityIdentifier("appIconsGrid")
        }
    }

    func makeView(for icon: ThemeIconScreen.IconVariant) -> some View {
        icon
            .listImage
            .resizable()
            .scaledToFit()
            .frame(width: 64, height: 64)
            .clipShape(.rect(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(.iconBorder, lineWidth: 1)
            }
            .drawingGroup()
            .overlay(alignment: .topTrailing) {
                if icon == iconViewModel.currentAppIcon {
                    Image(.thumbCheckmark)
                        .offset(x: 6, y: -6)
                        .transition(.opacity.combined(with: .scale))
                        .accessibilityHidden(true)
                }
            }
    }
}

#if DEBUG
#Preview {
    NavigationStack {
        ThemeIconScreen(analytics: AnalyticsService(providers: [NoopAnalyticsProvider()]))
    }
    .environment(AppSettings())
}
#endif
