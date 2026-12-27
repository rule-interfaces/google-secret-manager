public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserManaged: Hashable, Sendable, JSON.Coded {
        public var replicas: [Google.SecretManager.Replica]?

        public init(replicas: [Google.SecretManager.Replica]? = nil) {
            self.replicas = replicas
        }
    }
}
