public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project.Location {
    public struct Backups: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.SecretManager.Path.Project.Location {
    public var backups: Google.SecretManager.Path.Project.Location.Backups { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.SecretManager.Path.Project.Location.Backups {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListBackupsResponse {
        try await self.contract.projects.locations.backups.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.CreateQuery,
        _ request: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.backups.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
