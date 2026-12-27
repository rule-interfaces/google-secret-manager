public import Google_SecretManager_Types

extension Google.SecretManager.Path.Project.Secret {
    public struct Version: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let secretId: String
        package let versionId: String
    }
}

extension Google.SecretManager.Path.Project.Secret {
    public func version(_ versionId: String) -> Google.SecretManager.Path.Project.Secret.Version { .init(contract: contract, projectId: projectId, secretId: secretId, versionId: versionId) }
}

extension Google.SecretManager.Path.Project.Secret.Version {
    public func access() async throws(Google.SecretManager.Failure) -> Google.SecretManager.AccessSecretVersionResponse {
        try await self.contract.projects.secrets.versions.access(projectId: self.projectId, secretId: self.secretId, versionId: self.versionId)
    }

    public func destroy(etag: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.secrets.versions.destroy(
            projectId: self.projectId,
            secretId: self.secretId,
            versionId: self.versionId,
            GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Request.Destroy(etag: etag)
        )
    }

    public func disable(etag: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.secrets.versions.disable(
            projectId: self.projectId,
            secretId: self.secretId,
            versionId: self.versionId,
            GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Request.Disable(etag: etag)
        )
    }

    public func enable(etag: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.secrets.versions.enable(
            projectId: self.projectId,
            secretId: self.secretId,
            versionId: self.versionId,
            GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Request.Enable(etag: etag)
        )
    }

    public func get() async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.secrets.versions.get(projectId: self.projectId, secretId: self.secretId, versionId: self.versionId)
    }
}
