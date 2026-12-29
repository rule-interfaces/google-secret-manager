import Google_Secret_Manager
import Testing

@Suite struct `Google.SecretManager.Values Tests` {

    @Test(arguments: ["3.5s", "-3.5s", "1.000000001s"])
    func `a duration is made, written and read with the package's one import`(text: String) throws {
        let ttl = Coder.Text<Google.ProtocolBuffers.Duration>(text: text)
        #expect(ttl.value != nil)
        let secret = Google.SecretManager.Secret(ttl: ttl)
        let again = try Google.SecretManager.Secret.coder.parse(json: try Google.SecretManager.Secret.coder.json(secret))
        #expect(again.ttl?.text == text)
        #expect(again.ttl?.value == ttl.value)
    }

    @Test
    func `a mask of two paths is made and sent`() throws {
        let mask = try #require(Google.ProtocolBuffers.FieldMask(jsonPaths: ["labels", "versionDestroyTtl"]))
        let text = try Coder.Text(mask).text
        #expect(text == "labels,versionDestroyTtl")
        #expect(Coder.Text<Google.ProtocolBuffers.FieldMask>(text: text).value == mask)
    }
}
