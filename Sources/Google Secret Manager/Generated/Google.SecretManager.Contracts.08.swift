public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleSecretManagerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var locations: GoogleSecretManagerContracts.API.Projects.Locations { get }
            var secrets: GoogleSecretManagerContracts.API.Projects.Secrets { get }
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects: HTTP.Interface {}
