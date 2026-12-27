import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogConfig: Hashable, Sendable, JSON.Coded {
        @Named("exemptedMembers")
        public var exemptedMembers: [String]?
        @Named("logType")
        public var logType: Google.SecretManager.AuditLogConfig.LogType?

        public init(exemptedMembers: [String]? = nil, logType: Google.SecretManager.AuditLogConfig.LogType? = nil) {
            self.exemptedMembers = exemptedMembers
            self.logType = logType
        }
    }
}

extension Google.SecretManager.AuditLogConfig.LogType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOG_TYPE_UNSPECIFIED": .logTypeUnspecified
            case "ADMIN_READ": .adminRead
            case "DATA_WRITE": .dataWrite
            case "DATA_READ": .dataRead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logTypeUnspecified: "LOG_TYPE_UNSPECIFIED"
        case .adminRead: "ADMIN_READ"
        case .dataWrite: "DATA_WRITE"
        case .dataRead: "DATA_READ"
        case .other(let value): value
        }
    }
}

extension Google.SecretManager.AuditLogConfig {
    public enum LogType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logTypeUnspecified
        case adminRead
        case dataWrite
        case dataRead
        case other(String)
    }
}
