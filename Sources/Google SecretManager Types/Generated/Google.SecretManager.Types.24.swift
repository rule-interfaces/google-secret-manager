import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Automatic: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryption")
        public var customerManagedEncryption: Google.SecretManager.CustomerManagedEncryption?

        public init(customerManagedEncryption: Google.SecretManager.CustomerManagedEncryption? = nil) {
            self.customerManagedEncryption = customerManagedEncryption
        }
    }
}
