import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretVersionsListEntry: Hashable, Sendable, JSON.Coded {
        @Named("VersionId")
        public var versionId: String?
        @Named("VersionStages")
        public var versionStages: [String]?
        @Named("LastAccessedDate")
        public var lastAccessedDate: Double?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("KmsKeyIds")
        public var kmsKeyIds: [String]?

        public init(versionId: String? = nil, versionStages: [String]? = nil, lastAccessedDate: Double? = nil, createdDate: Double? = nil, kmsKeyIds: [String]? = nil) {
            self.versionId = versionId
            self.versionStages = versionStages
            self.lastAccessedDate = lastAccessedDate
            self.createdDate = createdDate
            self.kmsKeyIds = kmsKeyIds
        }
    }
}
