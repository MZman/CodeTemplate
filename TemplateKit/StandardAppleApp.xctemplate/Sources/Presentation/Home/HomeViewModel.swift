import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    @Published private(set) var items: [HomeItem] = []
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    private let fetchHomeDataUseCase: FetchHomeDataUseCaseProtocol

    init(fetchHomeDataUseCase: FetchHomeDataUseCaseProtocol) {
        self.fetchHomeDataUseCase = fetchHomeDataUseCase
    }

    func load() {
        guard !isLoading else { return }

        isLoading = true
        defer { isLoading = false }

        do {
            items = try fetchHomeDataUseCase.execute()
            errorMessage = nil
        } catch {
            items = []
            errorMessage = "Failed to load data: \(error.localizedDescription)"
        }
    }
}
