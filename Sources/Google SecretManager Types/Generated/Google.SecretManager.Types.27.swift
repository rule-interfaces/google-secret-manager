import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditConfig: Hashable, Sendable, JSON.Coded {
        @Named("auditLogConfigs")
        public var auditLogConfigs: [Google.SecretManager.AuditLogConfig]?
        public var service: String?

        public init(auditLogConfigs: [Google.SecretManager.AuditLogConfig]? = nil, service: String? = nil) {
            self.auditLogConfigs = auditLogConfigs
            self.service = service
        }
    }
}
