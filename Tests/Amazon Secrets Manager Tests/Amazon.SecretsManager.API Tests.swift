import Amazon_Secrets_Manager
import Amazon_Secrets_Manager_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Synchronization
import Testing

@Suite struct `Amazon.SecretsManager.API Tests` {}

extension `Amazon.SecretsManager.API Tests` {
    @Test(arguments: try Example.all())
    func `each request and reply of the model is read and written as Amazon states it`(example: Example) async throws {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of these bytes, none across an await; no atomic holds them.
        let sent = Mutex<[Byte]>([])
        var reply: [UInt8] = []
        if let output = example.output { try JSON.coder.serialize(output, into: &reply) }
        let answered = reply.map(Byte.init(bitPattern:))
        let secrets = Amazon.SecretsManager.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = request.content ?? [] }
            return HTTP.Router.Response(status: .ok, headers: [], content: answered)
        })
        var input: [UInt8] = []
        try JSON.coder.serialize(example.input, into: &input)
        var asked = try Amazon.SecretsManager.API.router.request(for: .getSecretValue(.init(secretId: "")))
        let target = HTTP.Field.Name(unchecked: "X-Amz-Target")
        asked.headers.remove(target)
        asked.headers.append(HTTP.Field(name: target, value: .init(unchecked: "secretsmanager.\(example.operation)")))
        asked.content = input.map(Byte.init(bitPattern:))

        let answer = await HTTP.answer(asked, with: secrets)

        #expect(try Example.members(sent.withLock { $0 }) == Example.flat(example.input).sorted())
        #expect(answer.status == (example.output == Optional<JSON>.none ? .noContent : .ok))
        if let output = example.output { #expect(try Example.members(answer.content) == Example.flat(output).sorted()) }
    }

    @Test
    func `the model gives examples of twenty-three operations`() throws {
        let examples = try Example.all()

        #expect(examples.count == 29)
        #expect(Set(examples.map(\.operation)).count == 23)
    }

    @Test
    func `bytes are sent as Base64`() throws {
        let call = Amazon.SecretsManager.API.Call.putSecretValue(.init(secretId: "demo", secretBinary: .init(bytes: bytes("fo"))))

        #expect(try Example.members(try Amazon.SecretsManager.API.router.request(for: call).content) == [".SecretBinary=\"Zm8=\"", ".SecretId=\"demo\"", "{}"])
        #expect(try Amazon.SecretsManager.API.Laws.reads(call))
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.SecretsManager.origin(region: "eu-west-1") == "https://secretsmanager.eu-west-1.amazonaws.com")
        #expect(Amazon.SecretsManager.dualStackOrigin(region: "eu-west-1") == "https://secretsmanager.eu-west-1.amazonaws.com")
        #expect(Amazon.SecretsManager.fipsOrigin(region: "us-east-1") == "https://secretsmanager-fips.us-east-1.amazonaws.com")
        #expect(Amazon.SecretsManager.fipsDualStackOrigin(region: "us-east-1") == "https://secretsmanager-fips.us-east-1.amazonaws.com")
    }
}
