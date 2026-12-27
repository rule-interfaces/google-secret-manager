import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replication: Hashable, Sendable, JSON.Coded {
        public var automatic: Google.SecretManager.Automatic?
        @Named("userManaged")
        public var userManaged: Google.SecretManager.UserManaged?

        public init(automatic: Google.SecretManager.Automatic? = nil, userManaged: Google.SecretManager.UserManaged? = nil) {
            self.automatic = automatic
            self.userManaged = userManaged
        }
    }
}
