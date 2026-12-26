import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateCrossAccountReplicaResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("CrossAccountReplicaARN")
        public var crossAccountReplicaARN: String?

        public init(arn: String? = nil, crossAccountReplicaARN: String? = nil) {
            self.arn = arn
            self.crossAccountReplicaARN = crossAccountReplicaARN
        }
    }
}
