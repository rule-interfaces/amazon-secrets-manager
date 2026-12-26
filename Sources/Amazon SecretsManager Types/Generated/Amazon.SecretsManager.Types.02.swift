import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SecretsManager.Filter.Key?
        @Named("Values")
        public var values: [String]?

        public init(key: Amazon.SecretsManager.Filter.Key? = nil, values: [String]? = nil) {
            self.key = key
            self.values = values
        }
    }
}

extension Amazon.SecretsManager.Filter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "description": .description
            case "name": .name
            case "tag-key": .tagKey
            case "tag-value": .tagValue
            case "primary-region": .primaryRegion
            case "owning-service": .owningService
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .description: "description"
        case .name: "name"
        case .tagKey: "tag-key"
        case .tagValue: "tag-value"
        case .primaryRegion: "primary-region"
        case .owningService: "owning-service"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Amazon.SecretsManager.Filter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case description
        case name
        case tagKey
        case tagValue
        case primaryRegion
        case owningService
        case all
        case other(String)
    }
}
