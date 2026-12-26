import Amazon_Secrets_Manager
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Sensitive Tests` {}

extension `Sensitive Tests` {
    static let secret = "hunter2"
    static let encoded = "aHVudGVyMg=="

    static func answered(_ body: String, _ status: IETF.RFC.`9110`.Status = .ok) -> Amazon.SecretsManager.API {
        Amazon.SecretsManager.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: bytes(body)) })
    }

    static func expectHidden(_ value: Any, _ location: SourceLocation = #_sourceLocation) {
        for text in printed(value) {
            #expect(!text.contains(secret) && !text.contains(encoded) && !text.contains("104"), sourceLocation: location)
            #expect(text.contains("hidden"), sourceLocation: location)
        }
    }

    @Test
    func `a request that holds the value of a secret prints none of it`() {
        let binary = bytes(Self.secret)
        let calls: [Amazon.SecretsManager.API.Call] = [
            .createSecret(.init(name: "demo", secretString: Self.secret)),
            .createSecret(.init(name: "demo", secretBinary: .init(bytes: binary))),
            .putSecretValue(.init(secretId: "demo", secretString: Self.secret, rotationToken: Self.secret)),
            .updateSecret(.init(secretId: "demo", secretBinary: .init(bytes: binary), secretString: Self.secret)),
        ]
        for call in calls {
            Self.expectHidden(call)
            #expect(String(describing: call).contains("demo"))
        }
    }

    @Test
    func `a reply that holds the value of a secret gives it, and prints none of it`() async throws {
        let body = "{\"Name\":\"demo\",\"SecretString\":\"\(Self.secret)\",\"SecretBinary\":\"\(Self.encoded)\"}"
        let one = try await Self.answered(body).getSecretValue(.init(secretId: "demo"))
        #expect(one.secretString == Self.secret)
        #expect(one.secretBinary?.bytes == bytes(Self.secret))
        Self.expectHidden(one)

        let many = try await Self.answered("{\"SecretValues\":[\(body)]}").batchGetSecretValue(.init(secretIdList: ["demo"]))
        #expect(many.secretValues?.first?.secretString == Self.secret)
        Self.expectHidden(many)

        let password = try await Self.answered("{\"RandomPassword\":\"\(Self.secret)\"}").getRandomPassword(.init())
        #expect(password.randomPassword == Self.secret)
        Self.expectHidden(password)
    }

    @Test
    func `a reply that cannot be read throws a failure without its words`() async throws {
        let secrets = Self.answered("{\"Name\":4,\"SecretString\":\"\(Self.secret)\"}")
        do throws(Amazon.SecretsManager.Failure) {
            _ = try await secrets.getSecretValue(.init(secretId: "demo"))
            Issue.record("the reply was read")
        } catch {
            #expect(error == .unreadable)
            for text in printed(error) { #expect(!text.contains(Self.secret)) }
        }
    }
}
