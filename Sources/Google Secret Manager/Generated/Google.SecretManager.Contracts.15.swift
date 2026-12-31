public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project {
    public struct Location: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.SecretManager.Path.Project {
    public func location(_ locationId: String) -> Google.SecretManager.Path.Project.Location { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.SecretManager.Path.Project.Location {
    public func get(fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Location {
        try await self.contract.projects.locations.get(projectId: self.projectId, locationId: self.locationId, GoogleSecretManagerContracts.API.Projects.Locations.Request.GetQuery(fields: fields))
    }
}
