public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project.Location {
    public struct Backup: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
        package let backupId: String
    }
}

extension Google.SecretManager.Path.Project.Location {
    public func backup(_ backupId: String) -> Google.SecretManager.Path.Project.Location.Backup { .init(contract: contract, projectId: projectId, locationId: locationId, backupId: backupId) }
}

extension Google.SecretManager.Path.Project.Location.Backup {
    public func get() async throws(Google.SecretManager.Failure) -> Google.SecretManager.Backup {
        try await self.contract.projects.locations.backups.get(projectId: self.projectId, locationId: self.locationId, backupId: self.backupId)
    }

    public func update(
        _ query: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.UpdateQuery,
        _ request: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.backups.update(projectId: self.projectId, locationId: self.locationId, backupId: self.backupId, query, request)
    }

    public func delete(etag: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.backups.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            backupId: self.backupId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.DeleteQuery(etag: etag)
        )
    }

    public func restore(destinationSecretId: String, destinationSecretParent: String, kmsKeyName: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.backups.restore(
            projectId: self.projectId,
            locationId: self.locationId,
            backupId: self.backupId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Restore(
                destinationSecretId: destinationSecretId,
                destinationSecretParent: destinationSecretParent,
                kmsKeyName: kmsKeyName
            )
        )
    }
}
