enum TemplateConfiguration {
    static let bundlePrefix = "___VARIABLE_bundlePrefix___"
    static let teamIdentifier = "___VARIABLE_teamIdentifier___"
    static let targetStrategy = "___VARIABLE_targetStrategy___"

    private static let persistenceRawValue = "___VARIABLE_persistenceEnabled___"
    static let persistenceEnabled = persistenceRawValue == "true" || persistenceRawValue == "1"

    static var defaultBundleIdentifier: String {
        "\(bundlePrefix).___PACKAGENAME:identifier___"
    }
}
