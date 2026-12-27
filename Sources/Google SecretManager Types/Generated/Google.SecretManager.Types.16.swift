import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudSqlSingleUserCredentials: Hashable, Sendable, JSON.Coded {
        @Named("instanceId")
        public var instanceId: String?
        public var password: String?
        public var username: String?

        public init(instanceId: String? = nil, password: String? = nil, username: String? = nil) {
            self.instanceId = instanceId
            self.password = password
            self.username = username
        }
    }
}

extension Google.SecretManager.CloudSqlSingleUserCredentials: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "instanceId": instanceId as Any,
                "password": password.map { _ in "hidden" } as Any,
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}
