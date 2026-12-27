public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSecretVersionResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var payload: Google.SecretManager.SecretPayload?

        public init(name: String? = nil, payload: Google.SecretManager.SecretPayload? = nil) {
            self.name = name
            self.payload = payload
        }
    }
}
