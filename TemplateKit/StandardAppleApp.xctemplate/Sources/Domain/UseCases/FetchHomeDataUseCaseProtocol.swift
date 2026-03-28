import Foundation

@MainActor
protocol FetchHomeDataUseCaseProtocol {
    func execute() throws -> [HomeItem]
}
