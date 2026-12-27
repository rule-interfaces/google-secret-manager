public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Backup: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("sourceSecret")
        public var sourceSecret: String?
        @Named("sourceSecretCreateTime")
        public var sourceSecretCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.SecretManager.Backup.State?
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
            state: Google.SecretManager.Backup.State? = nil,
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

extension Google.SecretManager.Backup.State {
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

extension Google.SecretManager.Backup {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case active
        case updating
        case failed
        case other(String)
    }
}
