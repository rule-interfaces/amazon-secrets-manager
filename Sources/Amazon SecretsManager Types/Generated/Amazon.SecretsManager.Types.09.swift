import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSecretResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("Name")
        public var name: String?
        @Named("DeletionDate")
        public var deletionDate: Double?

        public init(arn: String? = nil, name: String? = nil, deletionDate: Double? = nil) {
            self.arn = arn
            self.name = name
            self.deletionDate = deletionDate
        }
    }
}
