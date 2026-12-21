@testable import SwiftUI_Days
import Testing

@Suite("AnalyticsEvent tests")
struct AnalyticsEventTests {
    @Test("Имена user action соответствуют контракту аналитики")
    func userActionNames() {
        #expect(AnalyticsEvent.UserAction.delete.name == "delete")
        #expect(AnalyticsEvent.UserAction.sort.name == "sort")
        #expect(AnalyticsEvent.UserAction.openFilter.name == "open_filter")
        #expect(AnalyticsEvent.UserAction.applyFilter.name == "apply_filter")
        #expect(AnalyticsEvent.UserAction.resetFilter.name == "reset_filter")
        #expect(AnalyticsEvent.UserAction.itemSaved.name == "item_saved")
        #expect(AnalyticsEvent.UserAction.create.name == "create")
        #expect(AnalyticsEvent.UserAction.edit.name == "edit")
    }

    @Test("iconSelected возвращает корректное имя события")
    func iconSelectedName() {
        #expect(AnalyticsEvent.UserAction.iconSelected(iconName: "Any").name == "icon_selected")
    }

    @Test("Raw value экранов соответствует ожидаемым значениям")
    func appScreenRawValues() {
        #expect(AnalyticsEvent.AppScreen.root.rawValue == "root")
        #expect(AnalyticsEvent.AppScreen.main.rawValue == "main")
        #expect(AnalyticsEvent.AppScreen.item.rawValue == "item")
        #expect(AnalyticsEvent.AppScreen.more.rawValue == "more")
        #expect(AnalyticsEvent.AppScreen.themeIcon.rawValue == "theme_icon")
        #expect(AnalyticsEvent.AppScreen.appData.rawValue == "app_data")
        #expect(AnalyticsEvent.AppScreen.privacy.rawValue == "privacy")
    }

    @Test("Raw value ошибок приложения соответствует ожидаемым значениям")
    func appErrorKindRawValues() {
        #expect(AnalyticsEvent.AppErrorKind.setIcon.rawValue == "set_icon")
        #expect(AnalyticsEvent.AppErrorKind.createBackup.rawValue == "create_backup")
        #expect(AnalyticsEvent.AppErrorKind.restoreBackup.rawValue == "restore_backup")
        #expect(AnalyticsEvent.AppErrorKind.deleteAllData.rawValue == "delete_all_data")
    }
}
