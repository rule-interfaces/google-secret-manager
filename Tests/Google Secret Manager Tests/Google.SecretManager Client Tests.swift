#if HTTPClient
    import Byte
    import Google_Secret_Manager
    import Google_Secret_Manager_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.SecretManager Client Tests` {}

    extension `Google.SecretManager Client Tests` {
        @Test(
            arguments: [
                (origin: nil, address: "https://secretmanager.googleapis.com"),
                (origin: "https://secretmanager.europe-west4.rep.googleapis.com", address: "https://secretmanager.europe-west4.rep.googleapis.com"),
            ] as [(origin: String?, address: String)]
        )
        func `a new version is one request with its method, address, token and body`(origin: String?, address: String) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"name":"projects/p/secrets/s/versions/2"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client =
                if let origin {
                    try Google.SecretManager.client(access: access, origin: IETF.RFC.`3986`.URI(origin), over: network)
                } else {
                    try Google.SecretManager.client(access: access, over: network)
                }

            let version = try await Google.SecretManager.Path(Google.SecretManager.API(over: client)).project("p").secret("s")
                .addVersion(payload: .init(data: .init(bytes: "Hello".utf8.map(Byte.init(bitPattern:)))))

            #expect(version.name == "projects/p/secrets/s/versions/2")
            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == address + "/v1/projects/p/secrets/s:addVersion")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"payload":{"data":"SGVsbG8="}}"#)
        }
    }
#endif
