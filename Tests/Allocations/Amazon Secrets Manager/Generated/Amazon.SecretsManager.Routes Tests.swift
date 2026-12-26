#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Secrets_Manager
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSecretsManagerContracts.API.AssociateCrossAccountReplica.route", expected: 1) {
                Benchmark.consume(AmazonSecretsManagerContracts.API.AssociateCrossAccountReplica.route)
            }
            Self.record("AmazonSecretsManagerContracts.API.BatchGetSecretValue.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.BatchGetSecretValue.route) }
            Self.record("AmazonSecretsManagerContracts.API.CancelRotateSecret.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.CancelRotateSecret.route) }
            Self.record("AmazonSecretsManagerContracts.API.CreateSecret.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.CreateSecret.route) }
            Self.record("AmazonSecretsManagerContracts.API.DeleteResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.DeleteResourcePolicy.route) }
            Self.record("AmazonSecretsManagerContracts.API.DeleteSecret.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.DeleteSecret.route) }
            Self.record("AmazonSecretsManagerContracts.API.DescribeSecret.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.DescribeSecret.route) }
            Self.record("AmazonSecretsManagerContracts.API.DisassociateCrossAccountReplica.route", expected: 1) {
                Benchmark.consume(AmazonSecretsManagerContracts.API.DisassociateCrossAccountReplica.route)
            }
            Self.record("AmazonSecretsManagerContracts.API.GetRandomPassword.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.GetRandomPassword.route) }
            Self.record("AmazonSecretsManagerContracts.API.GetResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.GetResourcePolicy.route) }
            Self.record("AmazonSecretsManagerContracts.API.GetSecretValue.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.GetSecretValue.route) }
            Self.record("AmazonSecretsManagerContracts.API.ListResourcePolicies.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.ListResourcePolicies.route) }
            Self.record("AmazonSecretsManagerContracts.API.ListSecretVersionIds.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.ListSecretVersionIds.route) }
            Self.record("AmazonSecretsManagerContracts.API.ListSecrets.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.ListSecrets.route) }
            Self.record("AmazonSecretsManagerContracts.API.PutResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.PutResourcePolicy.route) }
            Self.record("AmazonSecretsManagerContracts.API.PutSecretValue.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.PutSecretValue.route) }
            Self.record("AmazonSecretsManagerContracts.API.RemoveRegionsFromReplication.route", expected: 1) {
                Benchmark.consume(AmazonSecretsManagerContracts.API.RemoveRegionsFromReplication.route)
            }
            Self.record("AmazonSecretsManagerContracts.API.ReplicateSecretToRegions.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.ReplicateSecretToRegions.route) }
            Self.record("AmazonSecretsManagerContracts.API.RestoreSecret.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.RestoreSecret.route) }
            Self.record("AmazonSecretsManagerContracts.API.RotateSecret.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.RotateSecret.route) }
            Self.record("AmazonSecretsManagerContracts.API.StopReplicationToReplica.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.StopReplicationToReplica.route) }
            Self.record("AmazonSecretsManagerContracts.API.TagResource.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.TagResource.route) }
            Self.record("AmazonSecretsManagerContracts.API.UntagResource.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.UntagResource.route) }
            Self.record("AmazonSecretsManagerContracts.API.UpdateSecret.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.UpdateSecret.route) }
            Self.record("AmazonSecretsManagerContracts.API.UpdateSecretVersionStage.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.UpdateSecretVersionStage.route) }
            Self.record("AmazonSecretsManagerContracts.API.ValidateResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonSecretsManagerContracts.API.ValidateResourcePolicy.route) }
        }
    }
#endif
