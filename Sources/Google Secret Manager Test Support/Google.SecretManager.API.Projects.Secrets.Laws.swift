public import Google_Secret_Manager

extension Google.SecretManager.API.Projects.Secrets {
    public enum Laws {}
}

extension Google.SecretManager.API.Projects.Secrets.Laws {
    public static func reads(_ call: Google.SecretManager.API.Projects.Secrets.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.SecretManager.API.Projects.Secrets.router)
    }
}
