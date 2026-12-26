import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociateCrossAccountReplicaResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("CrossAccountReplicaARN")
        public var crossAccountReplicaARN: String?
        @Named("ReplicationStatus")
        public var replicationStatus: Amazon.SecretsManager.AssociateCrossAccountReplicaResponse.ReplicationStatus?

        public init(arn: String? = nil, crossAccountReplicaARN: String? = nil, replicationStatus: Amazon.SecretsManager.AssociateCrossAccountReplicaResponse.ReplicationStatus? = nil) {
            self.arn = arn
            self.crossAccountReplicaARN = crossAccountReplicaARN
            self.replicationStatus = replicationStatus
        }
    }
}

extension Amazon.SecretsManager.AssociateCrossAccountReplicaResponse.ReplicationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InSync": .inSync
            case "Failed": .failed
            case "InProgress": .inProgress
            case "Pending": .pending
            case "Detached": .detached
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inSync: "InSync"
        case .failed: "Failed"
        case .inProgress: "InProgress"
        case .pending: "Pending"
        case .detached: "Detached"
        case .other(let value): value
        }
    }
}

extension Amazon.SecretsManager.AssociateCrossAccountReplicaResponse {
    public enum ReplicationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inSync
        case failed
        case inProgress
        case pending
        case detached
        case other(String)
    }
}
