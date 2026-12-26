import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveRegionsFromReplicationResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("ReplicationStatus")
        public var replicationStatus: [Amazon.SecretsManager.ReplicationStatus]?

        public init(arn: String? = nil, replicationStatus: [Amazon.SecretsManager.ReplicationStatus]? = nil) {
            self.arn = arn
            self.replicationStatus = replicationStatus
        }
    }
}
