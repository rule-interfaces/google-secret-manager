import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        @Named("auditConfigs")
        public var auditConfigs: [Google.SecretManager.AuditConfig]?
        public var bindings: [Google.SecretManager.Binding]?
        public var etag: IETF.RFC.`4648`.Base64.Bytes?
        public var version: Int32?

        public init(auditConfigs: [Google.SecretManager.AuditConfig]? = nil, bindings: [Google.SecretManager.Binding]? = nil, etag: IETF.RFC.`4648`.Base64.Bytes? = nil, version: Int32? = nil) {
            self.auditConfigs = auditConfigs
            self.bindings = bindings
            self.etag = etag
            self.version = version
        }
    }
}
