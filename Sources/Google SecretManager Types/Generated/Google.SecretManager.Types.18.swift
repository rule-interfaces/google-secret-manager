public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissionsResponse: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}
