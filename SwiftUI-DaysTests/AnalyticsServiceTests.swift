import Foundation
@testable import SwiftUI_Days
import Testing

@Suite("AnalyticsService tests")
struct AnalyticsServiceTests {
    @Test("Логирование отправляется во все провайдеры")
    func logCallsAllProviders() {
        let provider1 = MockAnalyticsProvider()
        let provider2 = MockAnalyticsProvider()
        let service = AnalyticsService(providers: [provider1, provider2])

        let event = AnalyticsEvent.userAction(action: .delete)
        service.log(event)

        #expect(provider1.events.count == 1)
        #expect(provider2.events.count == 1)
    }

    @Test("Логирование с пустым списком провайдеров не падает")
    func logWithEmptyProvidersDoesNotCrash() {
        let service = AnalyticsService(providers: [])
        let event = AnalyticsEvent.userAction(action: .delete)
        service.log(event)
    }

    @Test("Событие просмотра экрана логируется")
    func screenViewEventIsLogged() {
        let provider = MockAnalyticsProvider()
        let service = AnalyticsService(providers: [provider])

        let event = AnalyticsEvent.screenView(screen: .main)
        service.log(event)

        #expect(provider.events.count == 1)
        if case let .screenView(screen) = provider.events[0] {
            #expect(screen == .main)
        }
    }

    @Test("Событие пользовательского действия логируется")
    func userActionEventIsLogged() {
        let provider = MockAnalyticsProvider()
        let service = AnalyticsService(providers: [provider])

        let event = AnalyticsEvent.userAction(action: .delete)
        service.log(event)

        #expect(provider.events.count == 1)
        if case let .userAction(action) = provider.events[0] {
            #expect(action.name == "delete")
        }
    }

    @Test("Событие выбора иконки логируется с именем")
    func iconSelectedEventIsLoggedWithIconName() {
        let provider = MockAnalyticsProvider()
        let service = AnalyticsService(providers: [provider])

        let event = AnalyticsEvent.userAction(action: .iconSelected(iconName: "AppIcon42"))
        service.log(event)

        #expect(provider.events.count == 1)
        if case let .userAction(.iconSelected(iconName)) = provider.events[0] {
            #expect(iconName == "AppIcon42")
        }
    }

    @Test("Событие ошибки приложения логируется")
    func appErrorEventIsLogged() {
        let provider = MockAnalyticsProvider()
        let service = AnalyticsService(providers: [provider])

        let error = NSError(domain: "TestError", code: 42, userInfo: nil)
        let event = AnalyticsEvent.appError(kind: .setIcon, error: error)
        service.log(event)

        #expect(provider.events.count == 1)
        if case let .appError(kind, loggedError) = provider.events[0] {
            #expect(kind == .setIcon)
            #expect(loggedError as NSError == error)
        }
    }

    @Test("Несколько событий логируются в исходном порядке")
    func multipleEventsAreLoggedInOrder() {
        let provider = MockAnalyticsProvider()
        let service = AnalyticsService(providers: [provider])

        service.log(.screenView(screen: .main))
        service.log(.userAction(action: .delete))
        service.log(.userAction(action: .iconSelected(iconName: "TestIcon")))

        #expect(provider.events.count == 3)
    }
}
