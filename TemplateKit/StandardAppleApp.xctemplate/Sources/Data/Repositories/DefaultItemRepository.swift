import Foundation
import SwiftData

@MainActor
final class DefaultItemRepository: ItemRepositoryProtocol {
    private let persistenceController: PersistenceController

    init(persistenceController: PersistenceController) {
        self.persistenceController = persistenceController
    }

    func fetchHomeItems() throws -> [HomeItem] {
        try seedIfNeeded()

        let descriptor = FetchDescriptor<HomeItemRecord>(
            sortBy: [SortDescriptor(\HomeItemRecord.createdAt, order: .reverse)]
        )
        let records = try persistenceController.context.fetch(descriptor)

        return records.map {
            HomeItem(id: $0.id, title: $0.title, createdAt: $0.createdAt)
        }
    }

    private func seedIfNeeded() throws {
        let countDescriptor = FetchDescriptor<HomeItemRecord>()
        let count = try persistenceController.context.fetchCount(countDescriptor)

        guard count == 0 else { return }

        let welcome = HomeItemRecord(
            id: UUID(),
            title: "Welcome to ___PACKAGENAME___",
            createdAt: .now
        )
        persistenceController.context.insert(welcome)
        try persistenceController.context.save()
    }
}
