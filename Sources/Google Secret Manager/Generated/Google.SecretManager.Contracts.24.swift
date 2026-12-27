public import Coder
public import Google_Protocol_Buffers
public import Google_SecretManager_Types
public import JSON

extension Google.SecretManager.Path.Project {
    public struct Secret: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let secretId: String
    }
}

extension Google.SecretManager.Path.Project {
    public func secret(_ secretId: String) -> Google.SecretManager.Path.Project.Secret { .init(contract: contract, projectId: projectId, secretId: secretId) }
}

extension Google.SecretManager.Path.Project.Secret {
    public func addVersion(payload: Google.SecretManager.SecretPayload) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.secrets.addVersion(projectId: self.projectId, secretId: self.secretId, GoogleSecretManagerContracts.API.Projects.Secrets.Request.AddVersion(payload: payload))
    }

    public func get() async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret { try await self.contract.projects.secrets.get(projectId: self.projectId, secretId: self.secretId) }

    public func update(
        _ query: GoogleSecretManagerContracts.API.Projects.Secrets.Request.UpdateQuery,
        _ request: GoogleSecretManagerContracts.API.Projects.Secrets.Request.Update
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret {
        try await self.contract.projects.secrets.update(projectId: self.projectId, secretId: self.secretId, query, request)
    }

    public func delete(etag: String? = nil) async throws(Google.SecretManager.Failure) {
        try await self.contract.projects.secrets.delete(projectId: self.projectId, secretId: self.secretId, GoogleSecretManagerContracts.API.Projects.Secrets.Request.DeleteQuery(etag: etag))
    }

    public func enableManagedRotation(
        cloudSqlSingleUserCredentials: Google.SecretManager.CloudSqlSingleUserCredentials? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.secrets.enableManagedRotation(
            projectId: self.projectId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Secrets.Request.EnableManagedRotation(cloudSqlSingleUserCredentials: cloudSqlSingleUserCredentials)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Policy {
        try await self.contract.projects.secrets.getIamPolicy(
            projectId: self.projectId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Secrets.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func rotateSecret(_ request: JSON) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.secrets.rotateSecret(projectId: self.projectId, secretId: self.secretId, request)
    }

    public func setIamPolicy(
        policy: Google.SecretManager.Policy,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Policy {
        try await self.contract.projects.secrets.setIamPolicy(
            projectId: self.projectId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Secrets.Request.SetIamPolicy(policy: policy, updateMask: updateMask)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.TestIamPermissionsResponse {
        try await self.contract.projects.secrets.testIamPermissions(
            projectId: self.projectId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Secrets.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
