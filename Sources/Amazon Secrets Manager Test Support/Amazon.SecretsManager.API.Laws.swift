public import Amazon_Secrets_Manager

extension Amazon.SecretsManager.API {
    public enum Laws {}
}

extension Amazon.SecretsManager.API.Laws {
    public static func reads(_ call: Amazon.SecretsManager.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SecretsManager.API.router)
    }
}
