public import Coder
public import Google_SecretManager_Types
public import IETF_RFC_3339

extension Google.SecretManager.Path.Project.Location {
    public struct Backups: Sendable {
        package let contract: GoogleSecretManagerContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.SecretManager.Path.Project.Location {
    public var backups: Google.SecretManager.Path.Project.Location.Backups { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.SecretManager.Path.Project.Location.Backups {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListBackupsResponse {
        try await self.contract.projects.locations.backups.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        backupId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        sourceSecret: String? = nil,
        sourceSecretCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        versionCount: Int32? = nil
    ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation {
        try await self.contract.projects.locations.backups.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.CreateQuery(backupId: backupId, fields: fields),
            GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create(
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
}
