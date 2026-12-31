import Byte
import Google_Secret_Manager
import Google_Secret_Manager_Test_Support
import Testing

@Suite struct `Google.SecretManager.API.Laws Tests` {}

extension `Google.SecretManager.API.Laws Tests` {
    static let calls: [(call: Google.SecretManager.API.Call, method: HTTP.Method, target: String)] = [
        (
            .projects(.secrets(.addVersion(.init(projectId: "p", secretId: "s", .init(), .init(payload: .init(data: .init(bytes: "Hello".utf8.map(Byte.init(_:))))))))),
            .post,
            "/v1/projects/p/secrets/s:addVersion"
        ),
        (.projects(.secrets(.versions(.access(.init(projectId: "p", secretId: "s", versionId: "latest", .init()))))), .get, "/v1/projects/p/secrets/s/versions/latest:access"),
        (.projects(.secrets(.list(.init(projectId: "p", .init(pageSize: 2))))), .get, "/v1/projects/p/secrets?pageSize=2"),
        (.projects(.locations(.secrets(.get(.init(projectId: "p", locationId: "l", secretId: "s", .init()))))), .get, "/v1/projects/p/locations/l/secrets/s"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.SecretManager.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.SecretManager.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.SecretManager.API.Laws.reads(call))
    }
}
