import Foundation
import SwiftData

/// Версия 1: Исходная схема (без `colorTagData` и `displayOption`)
///
/// Соответствует релизу приложения 1.0
enum ItemSchemaV1: VersionedSchema {
    static let versionIdentifier = Schema.Version(1, 0, 0)

    static var models: [any PersistentModel.Type] {
        [Item.self]
    }

    @Model
    final class Item {
        var title = ""
        var details = ""
        var timestamp = Date.now

        init(title: String, details: String = "", timestamp: Date) {
            self.title = title
            self.details = details
            self.timestamp = timestamp
        }
    }
}
