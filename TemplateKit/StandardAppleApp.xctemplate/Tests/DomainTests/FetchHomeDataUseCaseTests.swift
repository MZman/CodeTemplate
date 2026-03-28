import Foundation
import XCTest
@testable import ___PACKAGENAMEASIDENTIFIER___

@MainActor
final class FetchHomeDataUseCaseTests: XCTestCase {
    func testExecuteReturnsRepositoryValues() throws {
        let expected = [
            HomeItem(id: UUID(), title: "One", createdAt: .now),
            HomeItem(id: UUID(), title: "Two", createdAt: .now)
        ]
        let repository = ItemRepositoryStub(result: .success(expected))
        let useCase = FetchHomeDataUseCase(repository: repository)

        let result = try useCase.execute()

        XCTAssertEqual(result, expected)
    }
}

@MainActor
private final class ItemRepositoryStub: ItemRepositoryProtocol {
    private let result: Result<[HomeItem], Error>

    init(result: Result<[HomeItem], Error>) {
        self.result = result
    }

    func fetchHomeItems() throws -> [HomeItem] {
        try result.get()
    }
}
