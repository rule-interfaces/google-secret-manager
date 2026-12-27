public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operation: Hashable, Sendable, JSON.Coded {
        public var done: Bool?
        public var error: Google.SecretManager.Status?
        public var metadata: [String: JSON]?
        public var name: String?
        public var response: [String: JSON]?

        public init(done: Bool? = nil, error: Google.SecretManager.Status? = nil, metadata: [String: JSON]? = nil, name: String? = nil, response: [String: JSON]? = nil) {
            self.done = done
            self.error = error
            self.metadata = metadata
            self.name = name
            self.response = response
        }
    }
}
