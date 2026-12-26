import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetSecretValueResponse: Hashable, Sendable, JSON.Coded {
        @Named("SecretValues")
        public var secretValues: [Amazon.SecretsManager.SecretValueEntry]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("Errors")
        public var errors: [Amazon.SecretsManager.APIError]?

        public init(secretValues: [Amazon.SecretsManager.SecretValueEntry]? = nil, nextToken: String? = nil, errors: [Amazon.SecretsManager.APIError]? = nil) {
            self.secretValues = secretValues
            self.nextToken = nextToken
            self.errors = errors
        }
    }
}
