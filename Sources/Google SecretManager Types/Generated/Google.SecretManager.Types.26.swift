public import JSON
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRotationStatus: Hashable, Sendable, JSON.Coded {
        public var error: Google.SecretManager.Status?
        public var state: Google.SecretManager.ManagedRotationStatus.State?

        public init(error: Google.SecretManager.Status? = nil, state: Google.SecretManager.ManagedRotationStatus.State? = nil) {
            self.error = error
            self.state = state
        }
    }
}

extension Google.SecretManager.ManagedRotationStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Google.SecretManager.ManagedRotationStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case inactive
        case other(String)
    }
}
