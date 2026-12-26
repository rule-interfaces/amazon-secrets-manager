import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicaRegion: Hashable, Sendable, JSON.Coded {
        @Named("Region")
        public var region: String?
        @Named("KmsKeyId")
        public var kmsKeyId: String?

        public init(region: String? = nil, kmsKeyId: String? = nil) {
            self.region = region
            self.kmsKeyId = kmsKeyId
        }
    }
}
