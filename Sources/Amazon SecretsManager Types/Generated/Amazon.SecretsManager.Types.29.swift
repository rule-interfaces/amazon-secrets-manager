import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateResourcePolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("PolicyValidationPassed")
        public var policyValidationPassed: Bool?
        @Named("ValidationErrors")
        public var validationErrors: [Amazon.SecretsManager.ValidationErrorsEntry]?

        public init(policyValidationPassed: Bool? = nil, validationErrors: [Amazon.SecretsManager.ValidationErrorsEntry]? = nil) {
            self.policyValidationPassed = policyValidationPassed
            self.validationErrors = validationErrors
        }
    }
}
