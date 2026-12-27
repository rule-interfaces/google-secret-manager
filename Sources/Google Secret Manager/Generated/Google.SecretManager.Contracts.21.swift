public import Coder
public import Google_Protocol_Buffers
public import Google_SecretManager_Types
public import JSON

extension Google.SecretManager.Path.Project.Location {
    public struct Secret: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
        package let secretId: String
    }
}

extension Google.SecretManager.Path.Project.Location {
    public func secret(_ secretId: String) -> Google.SecretManager.Path.Project.Location.Secret { .init(contract: contract, projectId: projectId, locationId: locationId, secretId: secretId) }
}

extension Google.SecretManager.Path.Project.Location.Secret {
    public func addVersion(payload: Google.SecretManager.SecretPayload) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.addVersion(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.AddVersion(payload: payload)
        )
    }

    public func get() async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret {
        try await self.contract.projects.locations.secrets.get(projectId: self.projectId, locationId: self.locationId, secretId: self.secretId)
    }

    public func update(
        _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.UpdateQuery,
        _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret {
        try await self.contract.projects.locations.secrets.update(projectId: self.projectId, locationId: self.locationId, secretId: self.secretId, query, request)
    }

    public func delete(etag: String? = nil) async throws(Google.SecretManager.Failure) {
        try await self.contract.projects.locations.secrets.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.DeleteQuery(etag: etag)
        )
    }

    public func enableManagedRotation(
        cloudSqlSingleUserCredentials: Google.SecretManager.CloudSqlSingleUserCredentials? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.enableManagedRotation(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.EnableManagedRotation(cloudSqlSingleUserCredentials: cloudSqlSingleUserCredentials)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Policy {
        try await self.contract.projects.locations.secrets.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func rotateSecret(_ request: JSON) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.rotateSecret(projectId: self.projectId, locationId: self.locationId, secretId: self.secretId, request)
    }

    public func setIamPolicy(
        policy: Google.SecretManager.Policy,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Policy {
        try await self.contract.projects.locations.secrets.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.SetIamPolicy(policy: policy, updateMask: updateMask)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.TestIamPermissionsResponse {
        try await self.contract.projects.locations.secrets.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
