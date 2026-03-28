import Foundation

struct AppEnvironment {
    let fetchHomeDataUseCase: FetchHomeDataUseCaseProtocol
}

final class DependencyContainer {
    let fetchHomeDataUseCase: FetchHomeDataUseCaseProtocol

    init(persistenceEnabled: Bool) {
        let repository: ItemRepositoryProtocol = persistenceEnabled
            ? DefaultItemRepository(persistenceController: .shared)
            : InMemoryItemRepository()

        self.fetchHomeDataUseCase = FetchHomeDataUseCase(repository: repository)
    }
}
