public import Google_Secret_Manager

extension Google.SecretManager.API.Projects.Locations.Backups {
    public enum Laws {}
}

extension Google.SecretManager.API.Projects.Locations.Backups.Laws {
    public static func reads(_ call: Google.SecretManager.API.Projects.Locations.Backups.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.SecretManager.API.Projects.Locations.Backups.router)
    }
}
