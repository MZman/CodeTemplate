import Foundation

@MainActor
protocol ItemRepositoryProtocol {
    func fetchHomeItems() throws -> [HomeItem]
}
