public import Google_SecretManager_Types

extension Google.SecretManager {
    public struct Path: Sendable {
        package let contract: GoogleSecretManagerContracts.API

        public init(_ api: GoogleSecretManagerContracts.API) { contract = api }
    }
}
