import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationErrorsEntry: Hashable, Sendable, JSON.Coded {
        @Named("CheckName")
        public var checkName: String?
        @Named("ErrorMessage")
        public var errorMessage: String?

        public init(checkName: String? = nil, errorMessage: String? = nil) {
            self.checkName = checkName
            self.errorMessage = errorMessage
        }
    }
}
