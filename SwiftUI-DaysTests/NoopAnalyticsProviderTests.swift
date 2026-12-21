import Foundation
@testable import SwiftUI_Days
import Testing

@Suite("NoopAnalyticsProvider tests")
struct NoopAnalyticsProviderTests {
    @Test("Noop провайдер не падает при screenView")
    func doesNotCrashOnScreenView() {
        let provider = NoopAnalyticsProvider()
        provider.log(event: .screenView(screen: .main))
    }

    @Test("Noop провайдер не падает при userAction")
    func doesNotCrashOnUserAction() {
        let provider = NoopAnalyticsProvider()
        provider.log(event: .userAction(action: .delete))
    }

    @Test("Noop провайдер не падает при iconSelected")
    func doesNotCrashOnIconSelected() {
        let provider = NoopAnalyticsProvider()
        provider.log(event: .userAction(action: .iconSelected(iconName: "AnyIcon")))
    }

    @Test("Noop провайдер не падает при appError")
    func doesNotCrashOnAppError() {
        let provider = NoopAnalyticsProvider()
        let error = NSError(domain: "TestError", code: 0, userInfo: nil)
        provider.log(event: .appError(kind: .createBackup, error: error))
    }
}
