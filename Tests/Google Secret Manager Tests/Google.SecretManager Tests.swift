import Byte
import Google_Secret_Manager
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import JSON
import Testing

@Suite struct `Google.SecretManager Tests` {}

extension `Google.SecretManager Tests` {
    static func read<Value: JSON.Coded>(_ text: String, as type: Value.Type) throws -> Value {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try Value.coder.parse(bytes.span)
    }

    static func answering(_ status: HTTP.Status, _ body: String) -> Google.SecretManager.Path {
        Google.SecretManager.Path(
            Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the policy that the description gives as its example is read, written and read again`() throws {
        let policy = try Self.read(
            """
            {"bindings": [
              {"role": "roles/resourcemanager.organizationAdmin", "members": ["user:mike@example.com", "group:admins@example.com",
               "domain:google.com", "serviceAccount:my-project-id@appspot.gserviceaccount.com"]},
              {"role": "roles/resourcemanager.organizationViewer", "members": ["user:eve@example.com"],
               "condition": {"title": "expirable access", "description": "Does not grant access after Sep 2020",
                             "expression": "request.time < timestamp('2020-10-01T00:00:00.000Z')"}}],
             "etag": "BwWWja0YfJA=", "version": 3}
            """,
            as: Google.SecretManager.Policy.self
        )
        #expect(policy.version == 3)
        #expect(policy.etag?.bytes.map(\.bitPattern) == [0x07, 0x05, 0x96, 0x8D, 0xAD, 0x18, 0x7C, 0x90])
        #expect(policy.bindings?.last?.condition?.title == "expirable access")
        let again = try Google.SecretManager.Policy.coder.parse(json: try Google.SecretManager.Policy.coder.json(policy))
        #expect(again == policy)
    }

    @Test
    func `a secret keeps its durations, its time and its aliases`() async throws {
        let secrets = Self.answering(
            .ok,
            """
            {"name": "projects/p/secrets/s", "createTime": "2026-12-25T10:30:00.123Z", "ttl": "3600s",
             "versionDestroyTtl": "86400s", "replication": {"automatic": {}},
             "rotation": {"rotationPeriod": "7200s"}, "versionAliases": {"live": "2"}}
            """
        )
        let secret = try await secrets.project("p").secret("s").get()
        #expect(secret.name == "projects/p/secrets/s")
        #expect(secret.createTime?.value != nil)
        #expect(secret.ttl?.value == Google.ProtocolBuffers.Duration(seconds: 3600, nanoseconds: 0))
        #expect(secret.rotation?.rotationPeriod?.text == "7200s")
        #expect(secret.replication?.automatic != nil)
        #expect(secret.versionAliases?.count == 1)
    }

    @Test
    func `a delete that Google answers with an empty object gives nothing back`() async throws {
        await #expect(throws: Never.self) {
            try await Self.answering(.ok, "{}").project("p").secret("s").delete()
        }
    }
}
