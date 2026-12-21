import Foundation
import SwiftData
import SwiftUI

/// Версия 2: Схема с `colorTagData`
///
/// Соответствует релизу приложения 1.5
enum ItemSchemaV2: VersionedSchema {
    static let versionIdentifier = Schema.Version(2, 0, 0)

    static var models: [any PersistentModel.Type] {
        [Item.self]
    }

    @Model
    final class Item {
        var title = ""
        var details = ""
        var timestamp = Date.now
        var colorTagData: Data?

        init(
            title: String,
            details: String = "",
            timestamp: Date,
            colorTag: Color? = nil
        ) {
            self.title = title
            self.details = details
            self.timestamp = timestamp
            self.colorTagData = colorTag.flatMap { color in
                try? NSKeyedArchiver.archivedData(
                    withRootObject: UIColor(color),
                    requiringSecureCoding: false
                )
            }
        }
    }
}
