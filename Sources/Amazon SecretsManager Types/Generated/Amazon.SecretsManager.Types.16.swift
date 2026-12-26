import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecretVersionIdsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Versions")
        public var versions: [Amazon.SecretsManager.SecretVersionsListEntry]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("ARN")
        public var arn: String?
        @Named("Name")
        public var name: String?

        public init(versions: [Amazon.SecretsManager.SecretVersionsListEntry]? = nil, nextToken: String? = nil, arn: String? = nil, name: String? = nil) {
            self.versions = versions
            self.nextToken = nextToken
            self.arn = arn
            self.name = name
        }
    }
}
