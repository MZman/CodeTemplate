import Foundation

@MainActor
struct FetchHomeDataUseCase: FetchHomeDataUseCaseProtocol {
    private let repository: ItemRepositoryProtocol

    init(repository: ItemRepositoryProtocol) {
        self.repository = repository
    }

    func execute() throws -> [HomeItem] {
        try repository.fetchHomeItems()
    }
}
