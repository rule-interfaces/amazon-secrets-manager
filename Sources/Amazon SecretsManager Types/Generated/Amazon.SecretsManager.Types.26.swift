import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopReplicationToReplicaResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?

        public init(arn: String? = nil) {
            self.arn = arn
        }
    }
}
