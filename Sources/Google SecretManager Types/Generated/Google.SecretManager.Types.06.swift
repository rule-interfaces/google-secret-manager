public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretVersion: Hashable, Sendable, JSON.Coded {
        @Named("clientSpecifiedPayloadChecksum")
        public var clientSpecifiedPayloadChecksum: Bool?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerManagedEncryption")
        public var customerManagedEncryption: Google.SecretManager.CustomerManagedEncryptionStatus?
        @Named("destroyTime")
        public var destroyTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        public var name: String?
        @Named("replicationStatus")
        public var replicationStatus: Google.SecretManager.ReplicationStatus?
        @Named("scheduledDestroyTime")
        public var scheduledDestroyTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.SecretManager.SecretVersion.State?

        public init(
            clientSpecifiedPayloadChecksum: Bool? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerManagedEncryption: Google.SecretManager.CustomerManagedEncryptionStatus? = nil,
            destroyTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            name: String? = nil,
            replicationStatus: Google.SecretManager.ReplicationStatus? = nil,
            scheduledDestroyTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.SecretManager.SecretVersion.State? = nil
        ) {
            self.clientSpecifiedPayloadChecksum = clientSpecifiedPayloadChecksum
            self.createTime = createTime
            self.customerManagedEncryption = customerManagedEncryption
            self.destroyTime = destroyTime
            self.etag = etag
            self.name = name
            self.replicationStatus = replicationStatus
            self.scheduledDestroyTime = scheduledDestroyTime
            self.state = state
        }
    }
}

extension Google.SecretManager.SecretVersion.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "DESTROYED": .destroyed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .destroyed: "DESTROYED"
        case .other(let value): value
        }
    }
}

extension Google.SecretManager.SecretVersion {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case enabled
        case disabled
        case destroyed
        case other(String)
    }
}
