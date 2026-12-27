public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secret: Hashable, Sendable, JSON.Coded {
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
        public var secretType: Google.SecretManager.Secret.SecretType?
        public var state: Google.SecretManager.Secret.State?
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
            secretType: Google.SecretManager.Secret.SecretType? = nil,
            state: Google.SecretManager.Secret.State? = nil,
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

extension Google.SecretManager.Secret.SecretType {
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

extension Google.SecretManager.Secret.State {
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

extension Google.SecretManager.Secret {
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

extension Google.SecretManager.Secret {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stateActive
        case stateRestoring
        case other(String)
    }
}
