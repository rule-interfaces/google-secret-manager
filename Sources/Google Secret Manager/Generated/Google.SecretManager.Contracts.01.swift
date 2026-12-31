public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_SecretManager_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleSecretManagerContracts.API.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backups: Backups.Interface, Sendable {
        public protocol Interface {
            func restore(
                projectId: String,
                locationId: String,
                backupId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.RestoreQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Restore
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.ListQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListBackupsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.CreateQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation
            func get(
                projectId: String,
                locationId: String,
                backupId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.GetQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Backup
            func update(
                projectId: String,
                locationId: String,
                backupId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.UpdateQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation
            func delete(
                projectId: String,
                locationId: String,
                backupId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.DeleteQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Operation
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups: HTTP.Interface {}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.ListQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.CreateQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        \.backupId
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.GetQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        \.backupId
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        \.backupId
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.DeleteQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "backups"
        HTTP.Segment.Value<String>(ending: ":restore")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.RestoreQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Restore.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups {
    public enum Request {}
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("backupId")
        public var backupId: String?
        public var fields: String?

        public init(backupId: String? = nil, fields: String? = nil) {
            self.backupId = backupId
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("sourceSecret")
        public var sourceSecret: String?
        @Named("sourceSecretCreateTime")
        public var sourceSecretCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("versionCount")
        public var versionCount: Int32?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            sourceSecret: String? = nil,
            sourceSecretCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versionCount: Int32? = nil
        ) {
            self.createTime = createTime
            self.etag = etag
            self.labels = labels
            self.name = name
            self.sourceSecret = sourceSecret
            self.sourceSecretCreateTime = sourceSecretCreateTime
            self.state = state
            self.updateTime = updateTime
            self.versionCount = versionCount
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("sourceSecret")
        public var sourceSecret: String?
        @Named("sourceSecretCreateTime")
        public var sourceSecretCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("versionCount")
        public var versionCount: Int32?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            sourceSecret: String? = nil,
            sourceSecretCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versionCount: Int32? = nil
        ) {
            self.createTime = createTime
            self.etag = etag
            self.labels = labels
            self.name = name
            self.sourceSecret = sourceSecret
            self.sourceSecretCreateTime = sourceSecretCreateTime
            self.state = state
            self.updateTime = updateTime
            self.versionCount = versionCount
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var etag: String?
        public var fields: String?

        public init(etag: String? = nil, fields: String? = nil) {
            self.etag = etag
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        @Named("destinationSecretId")
        public var destinationSecretId: String
        @Named("destinationSecretParent")
        public var destinationSecretParent: String
        @Named("kmsKeyName")
        public var kmsKeyName: String?

        public init(destinationSecretId: String, destinationSecretParent: String, kmsKeyName: String? = nil) {
            self.destinationSecretId = destinationSecretId
            self.destinationSecretParent = destinationSecretParent
            self.kmsKeyName = kmsKeyName
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "CREATING": .creating
            case "ACTIVE": .active
            case "UPDATING": .updating
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .creating: "CREATING"
        case .active: "ACTIVE"
        case .updating: "UPDATING"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case active
        case updating
        case failed
        case other(String)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "CREATING": .creating
            case "ACTIVE": .active
            case "UPDATING": .updating
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .creating: "CREATING"
        case .active: "ACTIVE"
        case .updating: "UPDATING"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case active
        case updating
        case failed
        case other(String)
    }
}
