import OSLog

enum AppLogger {
    private static let logger = Logger(
        subsystem: "___PACKAGENAME:identifier___",
        category: "application"
    )

    static func bootstrap(project: String, targetStrategy: String, persistenceEnabled: Bool) {
        logger.info("Project=\(project, privacy: .public)")
        logger.info("TargetStrategy=\(targetStrategy, privacy: .public)")
        logger.info("SwiftDataEnabled=\(persistenceEnabled, privacy: .public)")
    }
}
