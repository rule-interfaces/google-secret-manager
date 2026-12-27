import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourcePolicyMember: Hashable, Sendable, JSON.Coded {
        @Named("iamPolicyNamePrincipal")
        public var iamPolicyNamePrincipal: String?
        @Named("iamPolicyUidPrincipal")
        public var iamPolicyUidPrincipal: String?

        public init(iamPolicyNamePrincipal: String? = nil, iamPolicyUidPrincipal: String? = nil) {
            self.iamPolicyNamePrincipal = iamPolicyNamePrincipal
            self.iamPolicyUidPrincipal = iamPolicyUidPrincipal
        }
    }
}
