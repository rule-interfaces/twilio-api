public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_OAuth_Types

extension TwilioOAuthContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: TwilioOAuthContracts.API.V2.Token.Request.CreateQuery,
                _ request: TwilioOAuthContracts.API.V2.Token.Request.Create
            ) async throws(Twilio.OAuth.Failure) -> Twilio.OAuth.V2Oauth2TokenResponse
        }
    }
}

extension TwilioOAuthContracts.API.V2.Token: HTTP.Interface {}

extension TwilioOAuthContracts.API.V2.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/token"
        HTTP.Query.form(TwilioOAuthContracts.API.V2.Token.Request.CreateQuery.self)
        HTTP.Body.form(TwilioOAuthContracts.API.V2.Token.Request.Create.self)
    }
}

extension TwilioOAuthContracts.API.V2.Token {
    public enum Request {}
}

extension TwilioOAuthContracts.API.V2.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var accountSid: String?

        public init(accountSid: String? = nil) {
            self.accountSid = accountSid
        }
    }
}

extension TwilioOAuthContracts.API.V2.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var grantType: String
        public var clientId: String?
        public var clientSecret: String?
        public var code: String?
        public var redirectUri: String?
        public var audience: String?
        public var refreshToken: String?
        public var scope: String?
        public var codeVerifier: String?

        public init(
            grantType: String,
            clientId: String? = nil,
            clientSecret: String? = nil,
            code: String? = nil,
            redirectUri: String? = nil,
            audience: String? = nil,
            refreshToken: String? = nil,
            scope: String? = nil,
            codeVerifier: String? = nil
        ) {
            self.grantType = grantType
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.redirectUri = redirectUri
            self.audience = audience
            self.refreshToken = refreshToken
            self.scope = scope
            self.codeVerifier = codeVerifier
        }
    }
}
