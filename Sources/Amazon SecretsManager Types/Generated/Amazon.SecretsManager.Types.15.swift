import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourcePoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("ResourcePolicies")
        public var resourcePolicies: [Amazon.SecretsManager.ResourcePolicySummary]
        @Named("NextToken")
        public var nextToken: String?

        public init(resourcePolicies: [Amazon.SecretsManager.ResourcePolicySummary], nextToken: String? = nil) {
            self.resourcePolicies = resourcePolicies
            self.nextToken = nextToken
        }
    }
}
