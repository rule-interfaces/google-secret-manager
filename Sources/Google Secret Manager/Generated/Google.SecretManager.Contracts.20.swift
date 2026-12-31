public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project.Location {
    public struct Operation: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
        package let operationId: String
    }
}

extension Google.SecretManager.Path.Project.Location {
    public func operation(_ operationId: String) -> Google.SecretManager.Path.Project.Location.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, operationId: operationId)
    }
}

extension Google.SecretManager.Path.Project.Location.Operation {
    public func cancel() async throws(Google.SecretManager.Failure) {
        try await self.contract.projects.locations.operations.cancel(projectId: self.projectId, locationId: self.locationId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            operationId: self.operationId,
            GoogleSecretManagerContracts.API.Projects.Locations.Operations.Request.GetQuery(fields: fields)
        )
    }
}
