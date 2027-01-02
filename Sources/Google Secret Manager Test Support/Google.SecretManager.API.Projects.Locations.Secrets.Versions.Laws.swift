public import Google_Secret_Manager

extension Google.SecretManager.API.Projects.Locations.Secrets.Versions {
    public enum Laws {}
}

extension Google.SecretManager.API.Projects.Locations.Secrets.Versions.Laws {
    public static func reads(_ call: Google.SecretManager.API.Projects.Locations.Secrets.Versions.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.SecretManager.API.Projects.Locations.Secrets.Versions.router)
    }
}
