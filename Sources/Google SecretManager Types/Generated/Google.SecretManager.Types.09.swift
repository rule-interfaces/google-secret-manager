import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecretsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var secrets: [Google.SecretManager.Secret]?
        @Named("totalSize")
        public var totalSize: Int32?

        public init(nextPageToken: String? = nil, secrets: [Google.SecretManager.Secret]? = nil, totalSize: Int32? = nil) {
            self.nextPageToken = nextPageToken
            self.secrets = secrets
            self.totalSize = totalSize
        }
    }
}
