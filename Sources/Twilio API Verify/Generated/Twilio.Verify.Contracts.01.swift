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
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessTokens: AccessTokens.Interface, Sendable {
        public protocol Interface {
            func create(
                serviceSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.AccessTokens.Request.Create
            ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Verify.ServiceAccessToken>
            func get(serviceSid: String, sid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceAccessToken
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.AccessTokens: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.AccessTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "AccessTokens"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.AccessTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Verify.ServiceAccessToken.Codec>>, Twilio.Verify.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Verify.ServiceAccessToken.coder)), or: Twilio.Verify.Failure.refusal)
    }
}

extension TwilioVerifyContracts.API.V2.Services.AccessTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "AccessTokens"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Services.AccessTokens {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.AccessTokens.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("Identity")
        public var identity: String
        @Named("FactorType")
        public let factorType: TwilioVerifyContracts.API.V2.Services.AccessTokens.Request.Create.FactorType
        @Named("FactorFriendlyName")
        public var factorFriendlyName: String?
        @Named("Ttl")
        public var ttl: Int64?

        public init(identity: String, factorFriendlyName: String? = nil, ttl: Int64? = nil) {
            self.identity = identity
            self.factorFriendlyName = factorFriendlyName
            self.ttl = ttl
            self.factorType = .push
        }

        private init(identity: String, factorType: TwilioVerifyContracts.API.V2.Services.AccessTokens.Request.Create.FactorType, factorFriendlyName: String?, ttl: Int64?) {
            self.identity = identity
            self.factorType = factorType
            self.factorFriendlyName = factorFriendlyName
            self.ttl = ttl
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.AccessTokens.Request.Create.FactorType {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.AccessTokens.Request.Create {
    public enum FactorType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case push
    }
}
