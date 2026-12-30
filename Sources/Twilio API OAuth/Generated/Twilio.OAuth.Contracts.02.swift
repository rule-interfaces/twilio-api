import Coder_Macros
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

extension TwilioOAuthContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioOAuthContracts.API.V1.Token.Request.Create) async throws(Twilio.OAuth.Failure) -> Twilio.OAuth.V1Token
        }
    }
}

extension TwilioOAuthContracts.API.V1.Token: HTTP.Interface {}

extension TwilioOAuthContracts.API.V1.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/token"
        HTTP.Body.form(TwilioOAuthContracts.API.V1.Token.Request.Create.self)
    }
}

extension TwilioOAuthContracts.API.V1.Token {
    public enum Request {}
}

extension TwilioOAuthContracts.API.V1.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("GrantType")
        public var grantType: String
        @Named("ClientId")
        public var clientId: String
        @Named("ClientSecret")
        public var clientSecret: String?
        @Named("Code")
        public var code: String?
        @Named("RedirectUri")
        public var redirectUri: String?
        @Named("Audience")
        public var audience: String?
        @Named("RefreshToken")
        public var refreshToken: String?
        @Named("Scope")
        public var scope: String?

        public init(
            grantType: String,
            clientId: String,
            clientSecret: String? = nil,
            code: String? = nil,
            redirectUri: String? = nil,
            audience: String? = nil,
            refreshToken: String? = nil,
            scope: String? = nil
        ) {
            self.grantType = grantType
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.redirectUri = redirectUri
            self.audience = audience
            self.refreshToken = refreshToken
            self.scope = scope
        }
    }
}
