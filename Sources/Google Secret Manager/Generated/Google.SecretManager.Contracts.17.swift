public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project.Location {
    public struct Operations: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.SecretManager.Path.Project.Location {
    public var operations: Google.SecretManager.Path.Project.Location.Operations { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.SecretManager.Path.Project.Location.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListOperationsResponse {
        try await self.contract.projects.locations.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleSecretManagerContracts.API.Projects.Locations.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
