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
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var versions: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions { get }
            func addVersion(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.AddVersionQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.AddVersion
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion
            func enableManagedRotation(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.EnableManagedRotationQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.EnableManagedRotation
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion
            func getIamPolicy(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.GetIamPolicyQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Policy
            func rotateSecret(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.RotateSecretQuery,
                _ request: JSON
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion
            func setIamPolicy(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.SetIamPolicyQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.SetIamPolicy
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Policy
            func testIamPermissions(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.TestIamPermissionsQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.TestIamPermissions
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.ListQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListSecretsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.CreateQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret
            func get(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.GetQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret
            func update(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.UpdateQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Secret
            func delete(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.DeleteQuery
            ) async throws(Google.SecretManager.Failure)
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets: HTTP.Interface {}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.AddVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        HTTP.Segment.Value<String>(ending: ":addVersion")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.AddVersionQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.AddVersion.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.ListQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.CreateQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.GetQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.DeleteQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.EnableManagedRotation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        HTTP.Segment.Value<String>(ending: ":enableManagedRotation")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.EnableManagedRotationQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.EnableManagedRotation.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        HTTP.Segment.Value<String>(ending: ":rotateSecret")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.RotateSecretQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.SetIamPolicy.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.TestIamPermissions.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets {
    public enum Request {}
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddVersionQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddVersion: Hashable, Sendable, JSON.Coded {
        public var payload: Google.SecretManager.SecretPayload

        public init(payload: Google.SecretManager.SecretPayload) {
            self.payload = payload
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("secretId")
        public var secretId: String?
        public var fields: String?

        public init(secretId: String? = nil, fields: String? = nil) {
            self.secretId = secretId
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var annotations: [String: String]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerManagedEncryption")
        public var customerManagedEncryption: Google.SecretManager.CustomerManagedEncryption?
        public var etag: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [String: String]?
        public var name: String?
        @Named("policyMember")
        public var policyMember: Google.SecretManager.ResourcePolicyMember?
        public var replication: Google.SecretManager.Replication?
        public var rotation: Google.SecretManager.Rotation?
        @Named("secretType")
        public var secretType: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.SecretType?
        public var state: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.State?
        public var tags: [String: String]?
        public var topics: [Google.SecretManager.Topic]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("versionAliases")
        public var versionAliases: [String: Coder::Coder.Text<Int64>]?
        @Named("versionDestroyTtl")
        public var versionDestroyTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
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
        ) {
            self.annotations = annotations
            self.createTime = createTime
            self.customerManagedEncryption = customerManagedEncryption
            self.etag = etag
            self.expireTime = expireTime
            self.labels = labels
            self.name = name
            self.policyMember = policyMember
            self.replication = replication
            self.rotation = rotation
            self.secretType = secretType
            self.state = state
            self.tags = tags
            self.topics = topics
            self.ttl = ttl
            self.versionAliases = versionAliases
            self.versionDestroyTtl = versionDestroyTtl
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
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

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var annotations: [String: String]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerManagedEncryption")
        public var customerManagedEncryption: Google.SecretManager.CustomerManagedEncryption?
        public var etag: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [String: String]?
        public var name: String?
        @Named("policyMember")
        public var policyMember: Google.SecretManager.ResourcePolicyMember?
        public var replication: Google.SecretManager.Replication?
        public var rotation: Google.SecretManager.Rotation?
        @Named("secretType")
        public var secretType: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.SecretType?
        public var state: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.State?
        public var tags: [String: String]?
        public var topics: [Google.SecretManager.Topic]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("versionAliases")
        public var versionAliases: [String: Coder::Coder.Text<Int64>]?
        @Named("versionDestroyTtl")
        public var versionDestroyTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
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
        ) {
            self.annotations = annotations
            self.createTime = createTime
            self.customerManagedEncryption = customerManagedEncryption
            self.etag = etag
            self.expireTime = expireTime
            self.labels = labels
            self.name = name
            self.policyMember = policyMember
            self.replication = replication
            self.rotation = rotation
            self.secretType = secretType
            self.state = state
            self.tags = tags
            self.topics = topics
            self.ttl = ttl
            self.versionAliases = versionAliases
            self.versionDestroyTtl = versionDestroyTtl
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var etag: String?

        public init(etag: String? = nil) {
            self.etag = etag
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EnableManagedRotationQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableManagedRotation: Hashable, Sendable, JSON.Coded {
        @Named("cloudSqlSingleUserCredentials")
        public var cloudSqlSingleUserCredentials: Google.SecretManager.CloudSqlSingleUserCredentials?

        public init(cloudSqlSingleUserCredentials: Google.SecretManager.CloudSqlSingleUserCredentials? = nil) {
            self.cloudSqlSingleUserCredentials = cloudSqlSingleUserCredentials
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("options.requestedPolicyVersion")
        public var optionsRequestedPolicyVersion: Int32?
        public var fields: String?

        public init(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) {
            self.optionsRequestedPolicyVersion = optionsRequestedPolicyVersion
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RotateSecretQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.SecretManager.Policy
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        public init(policy: Google.SecretManager.Policy, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.policy = policy
            self.updateMask = updateMask
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.SecretType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECRET_TYPE_UNSPECIFIED": .secretTypeUnspecified
            case "CLOUD_SQL_DB_CREDENTIALS": .cloudSqlDbCredentials
            case "ACCESS_KEY": .accessKey
            case "CERTIFICATE": .certificate
            case "OTHER_DB_CREDENTIALS": .otherDbCredentials
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .secretTypeUnspecified: "SECRET_TYPE_UNSPECIFIED"
        case .cloudSqlDbCredentials: "CLOUD_SQL_DB_CREDENTIALS"
        case .accessKey: "ACCESS_KEY"
        case .certificate: "CERTIFICATE"
        case .otherDbCredentials: "OTHER_DB_CREDENTIALS"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "STATE_ACTIVE": .stateActive
            case "STATE_RESTORING": .stateRestoring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .stateActive: "STATE_ACTIVE"
        case .stateRestoring: "STATE_RESTORING"
        case .other(let value): value
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create {
    public enum SecretType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case secretTypeUnspecified
        case cloudSqlDbCredentials
        case accessKey
        case certificate
        case otherDbCredentials
        case other
        case otherValue(String)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stateActive
        case stateRestoring
        case other(String)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.SecretType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECRET_TYPE_UNSPECIFIED": .secretTypeUnspecified
            case "CLOUD_SQL_DB_CREDENTIALS": .cloudSqlDbCredentials
            case "ACCESS_KEY": .accessKey
            case "CERTIFICATE": .certificate
            case "OTHER_DB_CREDENTIALS": .otherDbCredentials
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .secretTypeUnspecified: "SECRET_TYPE_UNSPECIFIED"
        case .cloudSqlDbCredentials: "CLOUD_SQL_DB_CREDENTIALS"
        case .accessKey: "ACCESS_KEY"
        case .certificate: "CERTIFICATE"
        case .otherDbCredentials: "OTHER_DB_CREDENTIALS"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "STATE_ACTIVE": .stateActive
            case "STATE_RESTORING": .stateRestoring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .stateActive: "STATE_ACTIVE"
        case .stateRestoring: "STATE_RESTORING"
        case .other(let value): value
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update {
    public enum SecretType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case secretTypeUnspecified
        case cloudSqlDbCredentials
        case accessKey
        case certificate
        case otherDbCredentials
        case other
        case otherValue(String)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stateActive
        case stateRestoring
        case other(String)
    }
}
