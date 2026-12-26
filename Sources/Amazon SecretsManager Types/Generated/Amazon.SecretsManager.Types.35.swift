import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourcePolicySummary: Hashable, Sendable, JSON.Coded {
        @Named("PolicyName")
        public var policyName: String?

        public init(policyName: String? = nil) {
            self.policyName = policyName
        }
    }
}
