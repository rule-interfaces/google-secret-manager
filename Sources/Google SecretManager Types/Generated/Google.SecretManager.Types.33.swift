public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expr: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var expression: String?
        public var location: String?
        public var title: String?

        public init(description: String? = nil, expression: String? = nil, location: String? = nil, title: String? = nil) {
            self.description = description
            self.expression = expression
            self.location = location
            self.title = title
        }
    }
}
