import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replica: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryption")
        public var customerManagedEncryption: Google.SecretManager.CustomerManagedEncryption?
        public var location: String?

        public init(customerManagedEncryption: Google.SecretManager.CustomerManagedEncryption? = nil, location: String? = nil) {
            self.customerManagedEncryption = customerManagedEncryption
            self.location = location
        }
    }
}
