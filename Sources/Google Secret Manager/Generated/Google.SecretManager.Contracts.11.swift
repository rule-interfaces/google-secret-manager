public import Google_SecretManager_Types

extension Google.SecretManager.Path {
    public struct Projects: Sendable {
        package let contract: GoogleSecretManagerContracts.API
    }
}

extension Google.SecretManager.Path {
    public var projects: Google.SecretManager.Path.Projects { .init(contract: contract) }
}
