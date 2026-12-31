public import Coder
public import Google_Protocol_Buffers
public import Google_SecretManager_Types
public import IETF_RFC_3339

extension Google.SecretManager.Path.Project.Location {
    public struct Secrets: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.SecretManager.Path.Project.Location {
    public var secrets: Google.SecretManager.Path.Project.Location.Secrets { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.SecretManager.Path.Project.Location.Secrets {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListSecretsResponse {
        try await self.contract.projects.locations.secrets.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        secretId: String? = nil,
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
        secretType: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.SecretType? = nil,
        state: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.State? = nil,
        tags: [String: String]? = nil,
        topics: [Google.SecretManager.Topic]? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        versionAliases: [String: Coder::Coder.Text<Int64>]? = nil,
        versionDestroyTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret {
        try await self.contract.projects.locations.secrets.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.CreateQuery(secretId: secretId, fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create(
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
}
