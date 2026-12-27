import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationStatus: Hashable, Sendable, JSON.Coded {
        public var automatic: Google.SecretManager.AutomaticStatus?
        @Named("userManaged")
        public var userManaged: Google.SecretManager.UserManagedStatus?

        public init(automatic: Google.SecretManager.AutomaticStatus? = nil, userManaged: Google.SecretManager.UserManagedStatus? = nil) {
            self.automatic = automatic
            self.userManaged = userManaged
        }
    }
}
