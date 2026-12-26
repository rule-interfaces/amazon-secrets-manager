import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateCrossAccountReplicaResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("CrossAccountReplicaARN")
        public var crossAccountReplicaArn: String?

        public init(arn: String? = nil, crossAccountReplicaArn: String? = nil) {
            self.arn = arn
            self.crossAccountReplicaArn = crossAccountReplicaArn
        }
    }
}
