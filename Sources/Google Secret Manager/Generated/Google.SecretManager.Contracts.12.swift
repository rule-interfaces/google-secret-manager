public import Google_SecretManager_Types

extension Google.SecretManager.Path {
    public struct Project: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
    }
}

extension Google.SecretManager.Path {
    public func project(_ projectId: String) -> Google.SecretManager.Path.Project { .init(contract: contract, projectId: projectId) }
}
