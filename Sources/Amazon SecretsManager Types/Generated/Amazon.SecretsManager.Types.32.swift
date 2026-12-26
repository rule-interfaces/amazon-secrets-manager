import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationStatus: Hashable, Sendable, JSON.Coded {
        @Named("Region")
        public var region: String?
        @Named("KmsKeyId")
        public var kmsKeyId: String?
        @Named("Status")
        public var status: Amazon.SecretsManager.ReplicationStatus.Status?
        @Named("StatusMessage")
        public var statusMessage: String?
        @Named("LastAccessedDate")
        public var lastAccessedDate: Double?

        public init(region: String? = nil, kmsKeyId: String? = nil, status: Amazon.SecretsManager.ReplicationStatus.Status? = nil, statusMessage: String? = nil, lastAccessedDate: Double? = nil) {
            self.region = region
            self.kmsKeyId = kmsKeyId
            self.status = status
            self.statusMessage = statusMessage
            self.lastAccessedDate = lastAccessedDate
        }
    }
}

extension Amazon.SecretsManager.ReplicationStatus.Status {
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

extension Amazon.SecretsManager.ReplicationStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inSync
        case failed
        case inProgress
        case pending
        case detached
        case other(String)
    }
}
