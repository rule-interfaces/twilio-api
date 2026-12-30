public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(domainSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1DomainConfig
            func update(
                domainSid: String,
                _ request: TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Request.Update
            ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1DomainConfig>
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/LinkShortening/Domains"
        \.domainSid
        "Config"
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/LinkShortening/Domains"
        \.domainSid
        "Config"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Messaging.V1DomainConfig.Codec>>, Twilio.Messaging.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Messaging.V1DomainConfig.coder)), or: Twilio.Messaging.Failure.refusal)
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FallbackUrl")
        public var fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ContinueOnFailure")
        public var continueOnFailure: Bool?
        @Named("DisableHttps")
        public var disableHttps: Bool?

        public init(fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, continueOnFailure: Bool? = nil, disableHttps: Bool? = nil) {
            self.fallbackUrl = fallbackUrl
            self.callbackUrl = callbackUrl
            self.continueOnFailure = continueOnFailure
            self.disableHttps = disableHttps
        }
    }
}
