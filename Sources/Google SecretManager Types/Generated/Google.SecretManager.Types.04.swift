import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOperationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var operations: [Google.SecretManager.Operation]?
        public var unreachable: [String]?

        public init(nextPageToken: String? = nil, operations: [Google.SecretManager.Operation]? = nil, unreachable: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.operations = operations
            self.unreachable = unreachable
        }
    }
}
