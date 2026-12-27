import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBackupsResponse: Hashable, Sendable, JSON.Coded {
        public var backups: [Google.SecretManager.Backup]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var unreachable: [String]?

        public init(backups: [Google.SecretManager.Backup]? = nil, nextPageToken: String? = nil, unreachable: [String]? = nil) {
            self.backups = backups
            self.nextPageToken = nextPageToken
            self.unreachable = unreachable
        }
    }
}
