public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project.Location {
    public struct Secrets: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.SecretManager.Path.Project.Location {
    public var secrets: Google.SecretManager.Path.Project.Location.Secrets { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.SecretManager.Path.Project.Location.Secrets {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListSecretsResponse {
        try await self.contract.projects.locations.secrets.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.CreateQuery,
        _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret {
        try await self.contract.projects.locations.secrets.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
