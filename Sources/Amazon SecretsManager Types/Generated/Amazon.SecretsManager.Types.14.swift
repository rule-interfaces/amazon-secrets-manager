import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSecretValueResponse: Hashable, Sendable, JSON.Coded {
        @Named("ARN")
        public var arn: String?
        @Named("Name")
        public var name: String?
        @Named("VersionId")
        public var versionId: String?
        @Named("SecretBinary")
        public var secretBinary: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SecretString")
        public var secretString: String?
        @Named("VersionStages")
        public var versionStages: [String]?
        @Named("CreatedDate")
        public var createdDate: Double?

        public init(
            arn: String? = nil,
            name: String? = nil,
            versionId: String? = nil,
            secretBinary: IETF.RFC.`4648`.Base64.Bytes? = nil,
            secretString: String? = nil,
            versionStages: [String]? = nil,
            createdDate: Double? = nil
        ) {
            self.arn = arn
            self.name = name
            self.versionId = versionId
            self.secretBinary = secretBinary
            self.secretString = secretString
            self.versionStages = versionStages
            self.createdDate = createdDate
        }
    }
}

extension Amazon.SecretsManager.GetSecretValueResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "arn": arn as Any,
                "name": name as Any,
                "versionId": versionId as Any,
                "secretBinary": secretBinary.map { _ in "hidden" } as Any,
                "secretString": secretString.map { _ in "hidden" } as Any,
                "versionStages": versionStages as Any,
                "createdDate": createdDate as Any,
            ],
            displayStyle: .struct
        )
    }
}
