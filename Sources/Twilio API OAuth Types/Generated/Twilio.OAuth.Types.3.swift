public import JSON
public import JSON_Macros

extension Twilio.OAuth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2Oauth2TokenResponse: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var refreshToken: String?
        public var idToken: String?
        public var tokenType: String?
        public var expiresIn: Int64?

        public init(accessToken: String? = nil, refreshToken: String? = nil, idToken: String? = nil, tokenType: String? = nil, expiresIn: Int64? = nil) {
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.idToken = idToken
            self.tokenType = tokenType
            self.expiresIn = expiresIn
        }
    }
}
