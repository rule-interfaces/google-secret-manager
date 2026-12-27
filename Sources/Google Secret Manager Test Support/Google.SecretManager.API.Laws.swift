public import Google_Secret_Manager

extension Google.SecretManager.API {
    public enum Laws {}
}

extension Google.SecretManager.API.Laws {
    public static func reads(_ call: Google.SecretManager.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.SecretManager.API.router)
    }
}
