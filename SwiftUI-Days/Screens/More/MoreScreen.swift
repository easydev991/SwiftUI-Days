import SwiftUI

struct MoreScreen: View {
    @Environment(\.locale) private var locale
    @Environment(\.analyticsService) private var analytics
    @Environment(AppSettings.self) private var appSettings
    private var isRunningOnMac: Bool {
        ProcessInfo.processInfo.isiOSAppOnMac
    }

    private let appId = "id6744068216"

    var body: some View {
        NavigationStack {
            ScrollView {
                ZStack {
                    Spacer().containerRelativeFrame([.vertical])
                    VStack(spacing: 16) {
                        if isRunningOnMac {
                            verticalLayoutView
                        } else {
                            ViewThatFits(in: .horizontal) {
                                horizontalLayoutView
                                verticalLayoutView
                            }
                        }
                        appVersionTextView
                    }
                }
            }
            .scrollBounceBehavior(.basedOnSize)
            .navigationTitle(.more)
        }
        .trackScreen(.more)
    }
}

private extension MoreScreen {
    var horizontalLayoutView: some View {
        VStack(spacing: 16) {
            HStack(spacing: 24) {
                VStack(alignment: .trailing, spacing: 16) {
                    appThemeIconButtonView
                    privacyButtonView
                    appDataButtonView
                }
                VStack(alignment: .leading, spacing: 16) {
                    feedbackButtonView
                    rateAppButtonView
                    shareAppButtonView
                }
            }
            githubButtonView
        }
        .daysButtonStyle()
    }

    var verticalLayoutView: some View {
        VStack(spacing: 16) {
            appThemeIconButtonView
            privacyButtonView
            appDataButtonView
            feedbackButtonView
            rateAppButtonView
            shareAppButtonView
            githubButtonView
        }
        .daysButtonStyle()
    }

    @ViewBuilder
    var appThemeIconButtonView: some View {
        if !isRunningOnMac {
            NavigationLink(.appThemeAndIcon) {
                ThemeIconScreen(analytics: analytics)
            }
            .accessibilityIdentifier("appThemeIconButton")
        }
    }

    var appDataButtonView: some View {
        NavigationLink(.appData) {
            AppDataScreen()
        }
        .accessibilityIdentifier("appDataButton")
    }

    @ViewBuilder
    var privacyButtonView: some View {
        if !isRunningOnMac {
            NavigationLink(.privacy) {
                PrivacyScreen()
            }
        }
    }

    var feedbackButtonView: some View {
        Button(.sendFeedback, action: FeedbackSender.sendFeedback)
            .accessibilityIdentifier("sendFeedbackButton")
    }

    @ViewBuilder
    var rateAppButtonView: some View {
        if let appReviewLink = URL(string: "https://apps.apple.com/app/\(appId)?action=write-review") {
            Link(.rateTheApp, destination: appReviewLink)
                .accessibilityIdentifier("rateAppButton")
        }
    }

    @ViewBuilder
    var shareAppButtonView: some View {
        let languageCode = locale.identifier.split(separator: "_").first == "ru" ? "ru" : "us"
        if let appStoreLink = URL(string: "https://apps.apple.com/\(languageCode)/app/\(appId)") {
            ShareLink(item: appStoreLink) {
                Text(.shareTheApp)
            }
            .accessibilityIdentifier("shareAppButton")
        }
    }

    @ViewBuilder
    var githubButtonView: some View {
        if let githubLink = URL(string: "https://github.com/easydev991/SwiftUI-Days") {
            Link(.gitHubPage, destination: githubLink)
                .accessibilityIdentifier("githubButton")
        }
    }

    var appVersionTextView: some View {
        Text(.appVersion(appSettings.appVersion))
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
    }
}

#if DEBUG
#Preview {
    MoreScreen()
        .environment(AppSettings())
}
#endif
