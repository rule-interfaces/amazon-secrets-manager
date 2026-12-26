#if HTTPClient
    import Amazon_Secrets_Manager
    import Amazon_Secrets_Manager_HTTP_Client
    import Amazon_Signature
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.SecretsManager Tests` {}

    extension `Amazon.SecretsManager Tests` {
        @Test
        func `a call goes to its region's address, signed for that region and for Secrets Manager`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"Name\":\"demo\",\"SecretString\":\"value\"}"))
            }
            let credential = Amazon.Signature.Credential(id: "AKIDEXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY", token: "session")
            let client = Amazon.SecretsManager.client(credential: credential, region: "eu-west-1", now: { 1_440_938_160 }, over: network)
            let secrets = Amazon.SecretsManager.API(over: client)

            let secret = try await secrets.getSecretValue(.init(secretId: "demo"))
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://secretsmanager.eu-west-1.amazonaws.com/")
            #expect(request.headers[.contentType].first?.text == "application/x-amz-json-1.1")
            #expect(request.headers[.init(unchecked: "x-amz-target")].first?.text == "secretsmanager.GetSecretValue")
            #expect(request.headers[.init(unchecked: "x-amz-date")].first?.text == "20150830T123600Z")
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "session")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/secretsmanager/aws4_request, "))
            #expect(text(request.content) == "{\"SecretId\":\"demo\"}")
            #expect(secret == .init(name: "demo", secretString: "value"))
        }
    }
#endif
