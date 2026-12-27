import Byte
import Google_Secret_Manager
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.SecretManager.Failure.Refusal Tests` {}

extension `Google.SecretManager.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.SecretManager.Path {
        Google.SecretManager.Path(
            Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a refusal keeps Google's code, status, words and details`() async {
        let secrets = Self.answering(
            .notFound,
            """
            {"error": {"code": 404, "message": "Resource not found (resource=s).", "status": "NOT_FOUND",
                       "details": [{"@type": "type.googleapis.com/google.rpc.ErrorInfo"}]}}
            """
        )
        await #expect {
            try await secrets.project("p").secret("s").delete()
        } throws: { error in
            guard case Google.SecretManager.Failure.refused(.notFound, let explanation?) = error else { return false }
            return explanation.code == 404 && explanation.status == "NOT_FOUND"
                && explanation.message == "Resource not found (resource=s)." && explanation.details?.count == 1
        }
    }

    @Test
    func `a refusal that is no JSON keeps its status`() async {
        await #expect(throws: Google.SecretManager.Failure.refused(.badGateway, nil)) {
            try await Self.answering(.badGateway, "<html>").project("p").secret("s").delete()
        }
    }

    @Test
    func `a refusal is written as Google writes it and read back`() throws {
        let refusal = Google.SecretManager.Failure.Refusal()
        let failure = Google.SecretManager.Failure.refused(.conflict, .init(code: 409, message: "Exists.", status: "ALREADY_EXISTS"))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try refusal.serialize(failure, into: &response)
        #expect(response.status == .conflict)
        #expect(try refusal.parse(&response) == failure)
    }
}
