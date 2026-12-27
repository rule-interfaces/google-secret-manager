import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticStatus: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryption")
        public var customerManagedEncryption: Google.SecretManager.CustomerManagedEncryptionStatus?

        public init(customerManagedEncryption: Google.SecretManager.CustomerManagedEncryptionStatus? = nil) {
            self.customerManagedEncryption = customerManagedEncryption
        }
    }
}
