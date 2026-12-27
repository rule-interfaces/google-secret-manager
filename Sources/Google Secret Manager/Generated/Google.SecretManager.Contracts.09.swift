public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleSecretManagerContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var projects: GoogleSecretManagerContracts.API.Projects { get }
        }
    }
}

extension GoogleSecretManagerContracts.API: HTTP.Interface {}
