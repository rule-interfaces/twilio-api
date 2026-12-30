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
public import Twilio_API_Routes_Types

extension TwilioRoutesContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SipDomains: SipDomains.Interface, Sendable {
        public protocol Interface {
            func get(sipDomain: String) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V2SipDomain
            func update(sipDomain: String, _ request: TwilioRoutesContracts.API.V2.SipDomains.Request.Update) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V2SipDomain
        }
    }
}

extension TwilioRoutesContracts.API.V2.SipDomains: HTTP.Interface {}

extension TwilioRoutesContracts.API.V2.SipDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/SipDomains"
        \.sipDomain
    }
}

extension TwilioRoutesContracts.API.V2.SipDomains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/SipDomains"
        \.sipDomain
        HTTP.Body.form(TwilioRoutesContracts.API.V2.SipDomains.Request.Update.self)
    }
}

extension TwilioRoutesContracts.API.V2.SipDomains {
    public enum Request {}
}

extension TwilioRoutesContracts.API.V2.SipDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("VoiceRegion")
        public var voiceRegion: String?
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(voiceRegion: String? = nil, friendlyName: String? = nil) {
            self.voiceRegion = voiceRegion
            self.friendlyName = friendlyName
        }
    }
}
