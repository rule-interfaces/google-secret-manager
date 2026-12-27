import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerManagedEncryptionStatus: Hashable, Sendable, JSON.Coded {
        @Named("kmsKeyVersionName")
        public var kmsKeyVersionName: String?

        public init(kmsKeyVersionName: String? = nil) {
            self.kmsKeyVersionName = kmsKeyVersionName
        }
    }
}
