import SwiftData

@MainActor
final class PersistenceController {
    static let shared = PersistenceController()

    let container: ModelContainer
    let context: ModelContext

    private init(isInMemory: Bool = false) {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: isInMemory)

        do {
            container = try ModelContainer(for: HomeItemRecord.self, configurations: configuration)
            context = ModelContext(container)
        } catch {
            fatalError("Failed to initialize SwiftData container: \(error)")
        }
    }
}
