import Byte
import Google_Secret_Manager
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.SecretManager.SecretPayload Tests` {}

extension `Google.SecretManager.SecretPayload Tests` {
    static let value = "hunter2-value"
    static let encoded = "aHVudGVyMi12YWx1ZQ=="
    static var payload: Google.SecretManager.SecretPayload {
        .init(data: .init(bytes: value.utf8.map(Byte.init(bitPattern:))), dataCrc32c: .init(text: "1234567890"))
    }

    static func printed(_ subject: Any) -> [String] {
        var dumped = ""
        dump(subject, to: &dumped)
        return [String(describing: subject), String(reflecting: subject), "\(subject)", dumped]
    }

    static func shows(_ text: String) throws -> Bool {
        let data = try #require(payload.data)
        return [value, encoded, "1234567890", String(describing: data), String(describing: data.bytes)].contains { text.contains($0) }
    }

    static func answering(_ status: HTTP.Status, _ body: String) -> Google.SecretManager.Path {
        Google.SecretManager.Path(
            Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the value is read as its bytes, and no printed reply shows it`() async throws {
        let secrets = Self.answering(
            .ok,
            #"{"name": "projects/p/secrets/s/versions/1", "payload": {"data": "\#(Self.encoded)", "dataCrc32c": "1234567890"}}"#
        )
        let reply = try await secrets.project("p").secret("s").version("1").access()
        #expect(reply.payload?.data?.bytes.map(\.bitPattern) == Array(Self.value.utf8))
        let payload = try #require(reply.payload)
        for text in Self.printed(reply) + Self.printed(payload) + Self.printed([reply]) + Self.printed(Optional(reply) as Any) {
            #expect(try !Self.shows(text))
        }
        #expect(String(describing: payload).contains("hidden"))
    }

    @Test
    func `no printed call shows the value it sends`() throws {
        let call = Google.SecretManager.API.Call.projects(.secrets(.addVersion(.init(projectId: "p", secretId: "s", .init(), .init(payload: Self.payload)))))
        for text in Self.printed(call) {
            #expect(try !Self.shows(text))
        }
    }

    @Test
    func `no printed request shows the database password`() throws {
        let credentials = Google.SecretManager.CloudSqlSingleUserCredentials(instanceId: "i", password: Self.value, username: "u")
        let call = Google.SecretManager.API.Call.projects(
            .secrets(.enableManagedRotation(.init(projectId: "p", secretId: "s", .init(), .init(cloudSqlSingleUserCredentials: credentials))))
        )
        for text in Self.printed(credentials) + Self.printed(call) {
            #expect(!text.contains(Self.value))
        }
    }

    @Test(
        arguments: [
            (status: HTTP.Status.badRequest, body: #"{"error": {"code": 400, "message": "Data checksum mismatch.", "status": "INVALID_ARGUMENT"}}"#),
            (status: HTTP.Status.ok, body: #"{"payload": {"data": "aHVudGVyMi12YWx1ZQ==", "#),
        ]
    )
    func `a failed call's error does not show the value`(status: HTTP.Status, body: String) async throws {
        let secrets = Self.answering(status, body)
        var errors: [any Swift.Error] = []
        do throws(Google.SecretManager.Failure) {
            _ = try await secrets.project("p").secret("s").version("1").access()
        } catch {
            errors.append(error)
        }
        do throws(Google.SecretManager.Failure) {
            _ = try await secrets.project("p").secret("s").addVersion(payload: Self.payload)
        } catch {
            errors.append(error)
        }
        #expect(errors.count == 2)
        for error in errors {
            for text in Self.printed(error) {
                #expect(try !Self.shows(text))
            }
        }
    }
}
