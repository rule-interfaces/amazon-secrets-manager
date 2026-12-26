import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSecretResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("Name")
        public var name: String?
        @Named("VersionId")
        public var versionId: String?
        @Named("ReplicationStatus")
        public var replicationStatus: [Amazon.SecretsManager.ReplicationStatus]?

        public init(arn: String? = nil, name: String? = nil, versionId: String? = nil, replicationStatus: [Amazon.SecretsManager.ReplicationStatus]? = nil) {
            self.arn = arn
            self.name = name
            self.versionId = versionId
            self.replicationStatus = replicationStatus
        }
    }
}
