import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeSecretResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("Name")
        public var name: String?
        @Named("Type")
        public var type: String?
        @Named("Description")
        public var description: String?
        @Named("KmsKeyId")
        public var kmsKeyId: String?
        @Named("RotationEnabled")
        public var rotationEnabled: Bool?
        @Named("RotationLambdaARN")
        public var rotationLambdaARN: String?
        @Named("RotationRules")
        public var rotationRules: Amazon.SecretsManager.RotationRules?
        @Named("ExternalSecretRotationMetadata")
        public var externalSecretRotationMetadata: [Amazon.SecretsManager.ExternalSecretRotationMetadataItem]?
        @Named("ExternalSecretRotationRoleArn")
        public var externalSecretRotationRoleArn: String?
        @Named("LastRotatedDate")
        public var lastRotatedDate: Double?
        @Named("LastChangedDate")
        public var lastChangedDate: Double?
        @Named("LastAccessedDate")
        public var lastAccessedDate: Double?
        @Named("DeletedDate")
        public var deletedDate: Double?
        @Named("NextRotationDate")
        public var nextRotationDate: Double?
        @Named("Tags")
        public var tags: [Amazon.SecretsManager.Tag]?
        @Named("VersionIdsToStages")
        public var versionIdsToStages: [String: [String]]?
        @Named("OwningService")
        public var owningService: String?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("PrimaryRegion")
        public var primaryRegion: String?
        @Named("ReplicationStatus")
        public var replicationStatus: [Amazon.SecretsManager.ReplicationStatus]?
        @Named("CrossAccountPrimary")
        public var crossAccountPrimary: Amazon.SecretsManager.CrossAccountPrimary?
        @Named("CrossAccountReplicas")
        public var crossAccountReplicas: [Amazon.SecretsManager.CrossAccountReplicaEntry]?

        public init(
            arn: String? = nil,
            name: String? = nil,
            type: String? = nil,
            description: String? = nil,
            kmsKeyId: String? = nil,
            rotationEnabled: Bool? = nil,
            rotationLambdaARN: String? = nil,
            rotationRules: Amazon.SecretsManager.RotationRules? = nil,
            externalSecretRotationMetadata: [Amazon.SecretsManager.ExternalSecretRotationMetadataItem]? = nil,
            externalSecretRotationRoleArn: String? = nil,
            lastRotatedDate: Double? = nil,
            lastChangedDate: Double? = nil,
            lastAccessedDate: Double? = nil,
            deletedDate: Double? = nil,
            nextRotationDate: Double? = nil,
            tags: [Amazon.SecretsManager.Tag]? = nil,
            versionIdsToStages: [String: [String]]? = nil,
            owningService: String? = nil,
            createdDate: Double? = nil,
            primaryRegion: String? = nil,
            replicationStatus: [Amazon.SecretsManager.ReplicationStatus]? = nil,
            crossAccountPrimary: Amazon.SecretsManager.CrossAccountPrimary? = nil,
            crossAccountReplicas: [Amazon.SecretsManager.CrossAccountReplicaEntry]? = nil
        ) {
            self.arn = arn
            self.name = name
            self.type = type
            self.description = description
            self.kmsKeyId = kmsKeyId
            self.rotationEnabled = rotationEnabled
            self.rotationLambdaARN = rotationLambdaARN
            self.rotationRules = rotationRules
            self.externalSecretRotationMetadata = externalSecretRotationMetadata
            self.externalSecretRotationRoleArn = externalSecretRotationRoleArn
            self.lastRotatedDate = lastRotatedDate
            self.lastChangedDate = lastChangedDate
            self.lastAccessedDate = lastAccessedDate
            self.deletedDate = deletedDate
            self.nextRotationDate = nextRotationDate
            self.tags = tags
            self.versionIdsToStages = versionIdsToStages
            self.owningService = owningService
            self.createdDate = createdDate
            self.primaryRegion = primaryRegion
            self.replicationStatus = replicationStatus
            self.crossAccountPrimary = crossAccountPrimary
            self.crossAccountReplicas = crossAccountReplicas
        }
    }
}
