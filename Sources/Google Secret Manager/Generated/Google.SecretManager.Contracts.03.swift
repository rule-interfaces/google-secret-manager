import Coder_Macros
public import Form
public import Form_Macros
public import Google_SecretManager_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func access(
                projectId: String,
                locationId: String,
                secretId: String,
                versionId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.AccessQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.AccessSecretVersionResponse
            func destroy(
                projectId: String,
                locationId: String,
                secretId: String,
                versionId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.DestroyQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Destroy
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion
            func disable(
                projectId: String,
                locationId: String,
                secretId: String,
                versionId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.DisableQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Disable
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion
            func enable(
                projectId: String,
                locationId: String,
                secretId: String,
                versionId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.EnableQuery,
                _ request: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Enable
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion
            func get(
                projectId: String,
                locationId: String,
                secretId: String,
                versionId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.GetQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.SecretVersion
            func list(
                projectId: String,
                locationId: String,
                secretId: String,
                _ query: GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.ListQuery
            ) async throws(Google.SecretManager.Failure) -> Google.SecretManager.ListSecretVersionsResponse
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions: HTTP.Interface {}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Access: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        "versions"
        HTTP.Segment.Value<String>(ending: ":access")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.AccessQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Destroy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        "versions"
        HTTP.Segment.Value<String>(ending: ":destroy")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.DestroyQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Destroy.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        "versions"
        HTTP.Segment.Value<String>(ending: ":disable")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.DisableQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Disable.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        "versions"
        HTTP.Segment.Value<String>(ending: ":enable")
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.EnableQuery.self)
        HTTP.Body.json(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Enable.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        "versions"
        \.versionId
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.GetQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "secrets"
        \.secretId
        "versions"
        HTTP.Query.form(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.ListQuery.self)
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions {
    public enum Request {}
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AccessQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DestroyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destroy: Hashable, Sendable, JSON.Coded {
        public var etag: String?

        public init(etag: String? = nil) {
            self.etag = etag
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disable: Hashable, Sendable, JSON.Coded {
        public var etag: String?

        public init(etag: String? = nil) {
            self.etag = etag
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EnableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enable: Hashable, Sendable, JSON.Coded {
        public var etag: String?

        public init(etag: String? = nil) {
            self.etag = etag
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
