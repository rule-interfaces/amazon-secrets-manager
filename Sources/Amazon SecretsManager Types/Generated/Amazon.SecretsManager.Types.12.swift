import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRandomPasswordResponse: Hashable, Sendable, JSON.Coded {
        @Named("RandomPassword")
        public var randomPassword: String?

        public init(randomPassword: String? = nil) {
            self.randomPassword = randomPassword
        }
    }
}

extension Amazon.SecretsManager.GetRandomPasswordResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "randomPassword": randomPassword.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
