public import Coder
public import Google_Protocol_Buffers
public import Google_SecretManager_Types
public import IETF_RFC_3339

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
    public func get(fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Backup {
        try await self.contract.projects.locations.backups.get(
            projectId: self.projectId,
            locationId: self.locationId,
            backupId: self.backupId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        sourceSecret: String? = nil,
        sourceSecretCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        versionCount: Int32? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.backups.update(
            projectId: self.projectId,
            locationId: self.locationId,
            backupId: self.backupId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update(
                createTime: createTime,
                etag: etag,
                labels: labels,
                name: name,
                sourceSecret: sourceSecret,
                sourceSecretCreateTime: sourceSecretCreateTime,
                state: state,
                updateTime: updateTime,
                versionCount: versionCount
            )
        )
    }

    public func delete(etag: String? = nil, fields: String? = nil) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.backups.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            backupId: self.backupId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.DeleteQuery(etag: etag, fields: fields)
        )
    }

    public func restore(
        destinationSecretId: String,
        destinationSecretParent: String,
        fields: String? = nil,
        kmsKeyName: String? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.backups.restore(
            projectId: self.projectId,
            locationId: self.locationId,
            backupId: self.backupId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.RestoreQuery(fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Restore(
                destinationSecretId: destinationSecretId,
                destinationSecretParent: destinationSecretParent,
                kmsKeyName: kmsKeyName
            )
        )
    }
}
