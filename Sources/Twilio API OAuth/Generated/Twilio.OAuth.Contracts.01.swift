import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_OAuth_Types

extension TwilioOAuthContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioOAuthContracts.API.V1.Authorize.Request.GetQuery) async throws(Twilio.OAuth.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.OAuth.V1Authorize?>
        }
    }
}

extension TwilioOAuthContracts.API.V1.Authorize: HTTP.Interface {}

extension TwilioOAuthContracts.API.V1.Authorize.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authorize"
        HTTP.Query.form(TwilioOAuthContracts.API.V1.Authorize.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Twilio.OAuth.V1Authorize.Codec>>>, Twilio.OAuth.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Twilio.OAuth.V1Authorize.coder)), redirects: true), or: Twilio.OAuth.Failure.refusal)
    }
}

extension TwilioOAuthContracts.API.V1.Authorize {
    public enum Request {}
}

extension TwilioOAuthContracts.API.V1.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ResponseType")
        public var responseType: String?
        @Named("ClientId")
        public var clientId: String?
        @Named("RedirectUri")
        public var redirectUri: String?
        @Named("Scope")
        public var scope: String?
        @Named("State")
        public var state: String?

        public init(responseType: String? = nil, clientId: String? = nil, redirectUri: String? = nil, scope: String? = nil, state: String? = nil) {
            self.responseType = responseType
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.scope = scope
            self.state = state
        }
    }
}
