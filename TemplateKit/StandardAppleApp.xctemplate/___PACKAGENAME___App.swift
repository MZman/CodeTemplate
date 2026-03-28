import SwiftUI

@main
struct ___PACKAGENAME:identifier___App: App {
    private let container = DependencyContainer(
        persistenceEnabled: TemplateConfiguration.persistenceEnabled
    )

    var body: some Scene {
        WindowGroup {
            ContentView(
                viewModel: HomeViewModel(fetchHomeDataUseCase: container.fetchHomeDataUseCase)
            )
            .task {
                AppLogger.bootstrap(
                    project: "___PACKAGENAME___",
                    targetStrategy: TemplateConfiguration.targetStrategy,
                    persistenceEnabled: TemplateConfiguration.persistenceEnabled
                )
            }
        }
    }
}
