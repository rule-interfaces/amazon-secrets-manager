import Amazon_Secrets_Manager
import Amazon_Secrets_Manager_Test_Support
import Testing

@Suite struct `Amazon.SecretsManager.API.Laws Tests` {}

extension `Amazon.SecretsManager.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.SecretsManager.API.Request.GetSecretValue(secretId: "demo", versionStage: "AWSCURRENT")
        let call: Amazon.SecretsManager.API.Call = .getSecretValue(request)
        let sent = try Amazon.SecretsManager.API.router.request(for: call).content
        let secrets = Amazon.SecretsManager.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: "{\"SecretString\":\"value\"}".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.SecretsManager.API.Laws.reads(call))
        #expect(try await secrets.getSecretValue(request).secretString == "value")
    }
}
