import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLocationsResponse: Hashable, Sendable, JSON.Coded {
        public var locations: [Google.SecretManager.Location]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(locations: [Google.SecretManager.Location]? = nil, nextPageToken: String? = nil) {
            self.locations = locations
            self.nextPageToken = nextPageToken
        }
    }
}
