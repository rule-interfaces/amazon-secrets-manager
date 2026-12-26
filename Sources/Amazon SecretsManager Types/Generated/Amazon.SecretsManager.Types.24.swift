import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalSecretRotationMetadataItem: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String?
        @Named("Value")
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}
