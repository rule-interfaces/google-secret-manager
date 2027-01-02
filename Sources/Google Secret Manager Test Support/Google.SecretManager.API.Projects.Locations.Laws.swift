public import Google_Secret_Manager

extension Google.SecretManager.API.Projects.Locations {
    public enum Laws {}
}

extension Google.SecretManager.API.Projects.Locations.Laws {
    public static func reads(_ call: Google.SecretManager.API.Projects.Locations.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.SecretManager.API.Projects.Locations.router)
    }
}
