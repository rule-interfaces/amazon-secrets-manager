import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResourcePolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("Name")
        public var name: String?
        @Named("ResourcePolicy")
        public var resourcePolicy: String?
        @Named("PolicyName")
        public var policyName: String?

        public init(arn: String? = nil, name: String? = nil, resourcePolicy: String? = nil, policyName: String? = nil) {
            self.arn = arn
            self.name = name
            self.resourcePolicy = resourcePolicy
            self.policyName = policyName
        }
    }
}
