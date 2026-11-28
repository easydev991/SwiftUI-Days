import SwiftData

enum PreviewModelContainer {
    @MainActor
    static func make(with items: [Item]) -> ModelContainer {
        // Превью-хелпер: невозможность создать in-memory контейнер = ошибка разработчика.
        let container: ModelContainer
        do {
            container = try ModelContainer(
                for: Item.self,
                configurations: .init(isStoredInMemoryOnly: true)
            )
        } catch {
            fatalError("Preview ModelContainer failed: \(error)")
        }
        items.forEach(container.mainContext.insert)
        return container
    }
}
