import Foundation
import XCTest
@testable import ___PACKAGENAMEASIDENTIFIER___

@MainActor
final class HomeViewModelTests: XCTestCase {
    func testLoadPublishesItemsOnSuccess() {
        let expected = [
            HomeItem(id: UUID(), title: "One", createdAt: .now)
        ]
        let useCase = FetchHomeDataUseCaseStub(result: .success(expected))
        let viewModel = HomeViewModel(fetchHomeDataUseCase: useCase)

        viewModel.load()

        XCTAssertEqual(viewModel.items, expected)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    func testLoadPublishesErrorOnFailure() {
        let useCase = FetchHomeDataUseCaseStub(result: .failure(TestError.sample))
        let viewModel = HomeViewModel(fetchHomeDataUseCase: useCase)

        viewModel.load()

        XCTAssertTrue(viewModel.items.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }
}

@MainActor
private struct FetchHomeDataUseCaseStub: FetchHomeDataUseCaseProtocol {
    let result: Result<[HomeItem], Error>

    func execute() throws -> [HomeItem] {
        try result.get()
    }
}

private enum TestError: Error {
    case sample
}
