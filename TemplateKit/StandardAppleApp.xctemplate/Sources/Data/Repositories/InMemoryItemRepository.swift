import Foundation

@MainActor
struct InMemoryItemRepository: ItemRepositoryProtocol {
    func fetchHomeItems() throws -> [HomeItem] {
        [
            HomeItem(
                id: UUID(uuidString: "11111111-1111-1111-1111-111111111111") ?? UUID(),
                title: "Welcome to ___PACKAGENAME___",
                createdAt: .now
            ),
            HomeItem(
                id: UUID(uuidString: "22222222-2222-2222-2222-222222222222") ?? UUID(),
                title: "Replace with your first real use case",
                createdAt: .now.addingTimeInterval(-3600)
            )
        ]
    }
}
