import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIError: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String?
        @Named("ErrorCode")
        public var errorCode: String?
        @Named("Message")
        public var message: String?

        public init(secretId: String? = nil, errorCode: String? = nil, message: String? = nil) {
            self.secretId = secretId
            self.errorCode = errorCode
            self.message = message
        }
    }
}
