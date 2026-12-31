public import Coder
public import Google_Protocol_Buffers
public import Google_SecretManager_Types
public import IETF_RFC_3339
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
    public func addVersion(payload: Google.SecretManager.SecretPayload, fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.addVersion(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.AddVersionQuery(fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.AddVersion(payload: payload)
        )
    }

    public func get(fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret {
        try await self.contract.projects.locations.secrets.get(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        annotations: [String: String]? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        customerManagedEncryption: Google.SecretManager.CustomerManagedEncryption? = nil,
        etag: String? = nil,
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        policyMember: Google.SecretManager.ResourcePolicyMember? = nil,
        replication: Google.SecretManager.Replication? = nil,
        rotation: Google.SecretManager.Rotation? = nil,
        secretType: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.SecretType? = nil,
        state: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.State? = nil,
        tags: [String: String]? = nil,
        topics: [Google.SecretManager.Topic]? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        versionAliases: [String: Coder::Coder.Text<Int64>]? = nil,
        versionDestroyTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret {
        try await self.contract.projects.locations.secrets.update(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update(
                annotations: annotations,
                createTime: createTime,
                customerManagedEncryption: customerManagedEncryption,
                etag: etag,
                expireTime: expireTime,
                labels: labels,
                name: name,
                policyMember: policyMember,
                replication: replication,
                rotation: rotation,
                secretType: secretType,
                state: state,
                tags: tags,
                topics: topics,
                ttl: ttl,
                versionAliases: versionAliases,
                versionDestroyTtl: versionDestroyTtl
            )
        )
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
        fields: String? = nil,
        cloudSqlSingleUserCredentials: Google.SecretManager.CloudSqlSingleUserCredentials? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.enableManagedRotation(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.EnableManagedRotationQuery(fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.EnableManagedRotation(cloudSqlSingleUserCredentials: cloudSqlSingleUserCredentials)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Policy {
        try await self.contract.projects.locations.secrets.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func rotateSecret(
        _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.RotateSecretQuery,
        _ request: JSON
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion {
        try await self.contract.projects.locations.secrets.rotateSecret(projectId: self.projectId, locationId: self.locationId, secretId: self.secretId, query, request)
    }

    public func setIamPolicy(
        policy: Google.SecretManager.Policy,
        fields: String? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Policy {
        try await self.contract.projects.locations.secrets.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.SetIamPolicyQuery(fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.SetIamPolicy(policy: policy, updateMask: updateMask)
        )
    }

    public func testIamPermissions(fields: String? = nil, permissions: [String]? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.TestIamPermissionsResponse {
        try await self.contract.projects.locations.secrets.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            secretId: self.secretId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.TestIamPermissionsQuery(fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
