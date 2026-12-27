public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserManagedStatus: Hashable, Sendable, JSON.Coded {
        public var replicas: [Google.SecretManager.ReplicaStatus]?

        public init(replicas: [Google.SecretManager.ReplicaStatus]? = nil) {
            self.replicas = replicas
        }
    }
}
