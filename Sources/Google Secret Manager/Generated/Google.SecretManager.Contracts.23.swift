public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project.Location.Secret {
    public struct Version: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
        package let secretId: String
        package let versionId: String
    }
}

extension Google.SecretManager.Path.Project.Location.Secret {
    public func version(_ versionId: String) -> Google.SecretManager.Path.Project.Location.Secret.Version {
        .init(contract: contract, projectId: projectId, locationId: locationId, secretId: secretId, versionId: versionId)
    }
}

extension Google.SecretManager.Path.Project.Location.Secret.Version {
    public func access(fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.AccessSecretVersionResponse {
        try await self.contract.projects.locations.secrets.versions.access(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            versionId: self.versionId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.AccessQuery(fields: fields)
        )
    }

    public func destroy(fields: String? = nil, etag: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.versions.destroy(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            versionId: self.versionId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.DestroyQuery(fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Destroy(etag: etag)
        )
    }

    public func disable(fields: String? = nil, etag: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.versions.disable(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            versionId: self.versionId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.DisableQuery(fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Disable(etag: etag)
        )
    }

    public func enable(fields: String? = nil, etag: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.versions.enable(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            versionId: self.versionId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.EnableQuery(fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Enable(etag: etag)
        )
    }

    public func get(fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.versions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            versionId: self.versionId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.GetQuery(fields: fields)
        )
    }
}
