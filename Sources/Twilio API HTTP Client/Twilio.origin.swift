#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7617
    public import IETF_RFC_9110
    public import Twilio_API_Access

    extension Twilio {
        public static func origin(of service: Twilio.Service) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(service.rawValue).twilio.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            credentials: Twilio.Credentials,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let basic: IETF.RFC.`7617`.Basic
            do throws(IETF.RFC.`7617`.Basic.Error) {
                basic = try IETF.RFC.`7617`.Basic(userID: credentials.user, password: credentials.password)
            } catch {
                throw .invalidFieldValue(value: "", reason: "\(error)")
            }
            return try client.origin(origin).basic(basic)
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: String,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token: token)
        }
    }
#endif
