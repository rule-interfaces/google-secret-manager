#if HTTPClient
    public import Google_Secret_Manager
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Google.SecretManager {
        public static func client(
            access: IETF.RFC.`6750`.Bearer,
            origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: "https://secretmanager.googleapis.com"),
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(access)
        }
    }
#endif
