import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrossAccountReplicaEntry: Hashable, Sendable, JSON.Coded {
        @Named("ReplicaSecretARN")
        public var replicaSecretArn: String?
        @Named("ReplicationRoleARN")
        public var replicationRoleArn: String?
        @Named("ReplicationStatus")
        public var replicationStatus: Amazon.SecretsManager.CrossAccountReplicaEntry.ReplicationStatus?
        @Named("StatusMessage")
        public var statusMessage: String?

        public init(
            replicaSecretArn: String? = nil,
            replicationRoleArn: String? = nil,
            replicationStatus: Amazon.SecretsManager.CrossAccountReplicaEntry.ReplicationStatus? = nil,
            statusMessage: String? = nil
        ) {
            self.replicaSecretArn = replicaSecretArn
            self.replicationRoleArn = replicationRoleArn
            self.replicationStatus = replicationStatus
            self.statusMessage = statusMessage
        }
    }
}

extension Amazon.SecretsManager.CrossAccountReplicaEntry.ReplicationStatus {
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

extension Amazon.SecretsManager.CrossAccountReplicaEntry {
    public enum ReplicationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inSync
        case failed
        case inProgress
        case pending
        case detached
        case other(String)
    }
}
