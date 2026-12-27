import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecretVersionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("totalSize")
        public var totalSize: Int32?
        public var versions: [Google.SecretManager.SecretVersion]?

        public init(nextPageToken: String? = nil, totalSize: Int32? = nil, versions: [Google.SecretManager.SecretVersion]? = nil) {
            self.nextPageToken = nextPageToken
            self.totalSize = totalSize
            self.versions = versions
        }
    }
}
