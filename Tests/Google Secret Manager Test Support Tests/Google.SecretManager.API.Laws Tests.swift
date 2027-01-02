import Byte
import Google_Secret_Manager
import Google_Secret_Manager_Test_Support
import Testing

@Suite struct `Google.SecretManager.API.Laws Tests` {}

extension `Google.SecretManager.API.Laws Tests` {
    static let calls: [(call: Google.SecretManager.API.Call, method: HTTP.Method, target: String)] = [
        (
            .projects(.secrets(.addVersion(.init(projectId: "p", secretId: "s", .init(), .init(payload: .init(data: .init(bytes: [Byte](utf8: "Hello")))))))),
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

extension `Google.SecretManager.API.Laws Tests` {
    @Test
    func `a call of each nested interface is read back by its own router`() throws {
        #expect(try Google.SecretManager.API.Projects.Laws.reads(.secrets(.list(.init(projectId: "p", .init())))))
        #expect(try Google.SecretManager.API.Projects.Locations.Laws.reads(.get(.init(projectId: "p", locationId: "l", .init()))))
        #expect(try Google.SecretManager.API.Projects.Locations.Backups.Laws.reads(.get(.init(projectId: "p", locationId: "l", backupId: "b", .init()))))
        #expect(try Google.SecretManager.API.Projects.Locations.Operations.Laws.reads(.get(.init(projectId: "p", locationId: "l", operationId: "o", .init()))))
        #expect(try Google.SecretManager.API.Projects.Locations.Secrets.Laws.reads(.get(.init(projectId: "p", locationId: "l", secretId: "s", .init()))))
        #expect(try Google.SecretManager.API.Projects.Locations.Secrets.Versions.Laws.reads(.access(.init(projectId: "p", locationId: "l", secretId: "s", versionId: "latest", .init()))))
        #expect(try Google.SecretManager.API.Projects.Secrets.Laws.reads(.get(.init(projectId: "p", secretId: "s", .init()))))
        #expect(try Google.SecretManager.API.Projects.Secrets.Versions.Laws.reads(.access(.init(projectId: "p", secretId: "s", versionId: "latest", .init()))))
    }
}
