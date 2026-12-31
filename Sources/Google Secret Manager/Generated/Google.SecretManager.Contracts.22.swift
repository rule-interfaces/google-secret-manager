public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project.Location.Secret {
    public struct Versions: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
        package let secretId: String
    }
}

extension Google.SecretManager.Path.Project.Location.Secret {
    public var versions: Google.SecretManager.Path.Project.Location.Secret.Versions { .init(contract: contract, projectId: projectId, locationId: locationId, secretId: secretId) }
}

extension Google.SecretManager.Path.Project.Location.Secret.Versions {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListSecretVersionsResponse {
        try await self.contract.projects.locations.secrets.versions.list(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
