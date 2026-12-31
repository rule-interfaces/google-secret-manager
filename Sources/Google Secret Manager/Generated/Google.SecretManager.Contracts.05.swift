import Coder_Macros
public import Form
public import Form_Macros
public import Google_SecretManager_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleSecretManagerContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var backups: GoogleSecretManagerContracts.API.Projects.Locations.Backups { get }
            var operations: GoogleSecretManagerContracts.API.Projects.Locations.Operations { get }
            var secrets: GoogleSecretManagerContracts.API.Projects.Locations.Secrets { get }
            func get(
                projectId: String,
                locationId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Request.GetQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.Location
            func list(
                projectId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Request.ListQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListLocationsResponse
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations: HTTP.Interface {}

extension GoogleSecretManagerContracts.API.Projects.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Request.GetQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Request.ListQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations {
    public enum Request {}
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("extraLocationTypes")
        public var extraLocationTypes: [String]?
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(extraLocationTypes: [String]? = nil, filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.extraLocationTypes = extraLocationTypes
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
