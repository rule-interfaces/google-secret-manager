public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project {
    public struct Locations: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
    }
}

extension Google.SecretManager.Path.Project {
    public var locations: Google.SecretManager.Path.Project.Locations { .init(contract: contract, projectId: projectId) }
}

extension Google.SecretManager.Path.Project.Locations {
    public func list(
        extraLocationTypes: [String]? = nil,
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListLocationsResponse {
        try await self.contract.projects.locations.list(
            projectId: self.projectId,
            GoogleSecretManagerContracts.API.Projects.Locations.Request.ListQuery(extraLocationTypes: extraLocationTypes, filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
