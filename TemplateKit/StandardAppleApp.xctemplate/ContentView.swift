import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        HomeView(viewModel: viewModel)
    }
}

#Preview {
    ContentView(
        viewModel: HomeViewModel(
            fetchHomeDataUseCase: FetchHomeDataUseCase(
                repository: InMemoryItemRepository()
            )
        )
    )
}
