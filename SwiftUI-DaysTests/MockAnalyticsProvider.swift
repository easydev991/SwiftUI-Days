@testable import SwiftUI_Days

final class MockAnalyticsProvider: AnalyticsProvider {
    private(set) var events: [AnalyticsEvent] = []

    func log(event: AnalyticsEvent) {
        events.append(event)
    }

    func reset() {
        events = []
    }
}
