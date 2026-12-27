public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project {
    public struct Secrets: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
    }
}

extension Google.SecretManager.Path.Project {
    public var secrets: Google.SecretManager.Path.Project.Secrets { .init(contract: contract, projectId: projectId) }
}

extension Google.SecretManager.Path.Project.Secrets {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListSecretsResponse {
        try await self.contract.projects.secrets.list(
            projectId: self.projectId,
            GoogleSecretManagerContracts.API.Projects.Secrets.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleSecretManagerContracts.API.Projects.Secrets.Request.CreateQuery,
        _ request: GoogleSecretManagerContracts.API.Projects.Secrets.Request.Create
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret {
        try await self.contract.projects.secrets.create(projectId: self.projectId, query, request)
    }
}
