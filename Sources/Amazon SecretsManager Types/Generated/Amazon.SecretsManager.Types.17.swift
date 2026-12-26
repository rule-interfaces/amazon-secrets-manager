import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecretsResponse: Hashable, Sendable, JSON.Coded {
        @Named("SecretList")
        public var secretList: [Amazon.SecretsManager.SecretListEntry]?
        @Named("NextToken")
        public var nextToken: String?

        public init(secretList: [Amazon.SecretsManager.SecretListEntry]? = nil, nextToken: String? = nil) {
            self.secretList = secretList
            self.nextToken = nextToken
        }
    }
}
