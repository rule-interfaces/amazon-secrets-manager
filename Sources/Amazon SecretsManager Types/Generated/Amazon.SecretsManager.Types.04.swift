import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelRotateSecretResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("Name")
        public var name: String?
        @Named("VersionId")
        public var versionId: String?

        public init(arn: String? = nil, name: String? = nil, versionId: String? = nil) {
            self.arn = arn
            self.name = name
            self.versionId = versionId
        }
    }
}
