#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Secrets_Manager
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Mirrors that hide a value`() {
            let create = Amazon.SecretsManager.API.Request.CreateSecret(name: "demo", secretString: "value")
            let put = Amazon.SecretsManager.API.Request.PutSecretValue(secretId: "demo", secretString: "value")
            let update = Amazon.SecretsManager.API.Request.UpdateSecret(secretId: "demo", secretString: "value")
            Self.record("AmazonSecretsManagerContracts.API.Request.CreateSecret.customMirror", expected: 4) { Benchmark.consume(create.customMirror) }
            Self.record("AmazonSecretsManagerContracts.API.Request.PutSecretValue.customMirror", expected: 4) { Benchmark.consume(put.customMirror) }
            Self.record("AmazonSecretsManagerContracts.API.Request.UpdateSecret.customMirror", expected: 4) { Benchmark.consume(update.customMirror) }
        }
    }
#endif
