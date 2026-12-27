import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaStatus: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryption")
        public var customerManagedEncryption: Google.SecretManager.CustomerManagedEncryptionStatus?
        public var location: String?

        public init(customerManagedEncryption: Google.SecretManager.CustomerManagedEncryptionStatus? = nil, location: String? = nil) {
            self.customerManagedEncryption = customerManagedEncryption
            self.location = location
        }
    }
}
