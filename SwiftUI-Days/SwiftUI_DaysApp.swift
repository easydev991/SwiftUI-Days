import SwiftData
import SwiftUI

@main
struct SwiftUIDaysApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @State private var appSettings = AppSettings()
    @State private var reviewService = ReviewService()
    private let analyticsService: AnalyticsService
    private let sharedModelContainer: ModelContainer

    #if DEBUG
    init() {
        if ProcessInfo.processInfo.arguments.contains("UITest") {
            UIView.setAnimationsEnabled(false)
            self.analyticsService = AnalyticsService(providers: [NoopAnalyticsProvider()])
            self.sharedModelContainer = PreviewModelContainer.make(
                with: Item.makeDemoList(isEnglish: Locale.current.identifier == "en-US")
            )
        } else {
            self.analyticsService = AnalyticsService(providers: [FirebaseAnalyticsProvider()])
            let schema = Schema([Item.self])
            let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
            do {
                self.sharedModelContainer = try ModelContainer(
                    for: schema,
                    migrationPlan: ItemMigrationPlan.self,
                    configurations: [modelConfiguration]
                )
            } catch {
                fatalError("Не смогли создать ModelContainer: \(error)")
            }
        }
    }
    #else
    init() {
        self.analyticsService = AnalyticsService(providers: [FirebaseAnalyticsProvider()])
        let schema = Schema([Item.self])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            self.sharedModelContainer = try ModelContainer(
                for: schema,
                migrationPlan: ItemMigrationPlan.self,
                configurations: [modelConfiguration]
            )
        } catch {
            fatalError("Не смогли создать ModelContainer: \(error)")
        }
    }
    #endif

    var body: some Scene {
        WindowGroup {
            RootScreen()
                .environment(appSettings)
                .environment(reviewService)
                .environment(QuickActionService.shared)
                .environment(\.analyticsService, analyticsService)
                .preferredColorScheme(appSettings.appTheme.colorScheme)
        }
        .modelContainer(sharedModelContainer)
    }
}
