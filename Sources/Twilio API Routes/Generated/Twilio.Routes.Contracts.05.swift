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

extension TwilioRoutesContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            func get(phoneNumber: String) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V3PhoneNumber
            func update(phoneNumber: String, _ request: TwilioRoutesContracts.API.V3.PhoneNumbers.Request.Update) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V3PhoneNumber
        }
    }
}

extension TwilioRoutesContracts.API.V3.PhoneNumbers: HTTP.Interface {}

extension TwilioRoutesContracts.API.V3.PhoneNumbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/PhoneNumbers"
        \.phoneNumber
    }
}

extension TwilioRoutesContracts.API.V3.PhoneNumbers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/PhoneNumbers"
        \.phoneNumber
        HTTP.Body.form(TwilioRoutesContracts.API.V3.PhoneNumbers.Request.Update.self)
    }
}

extension TwilioRoutesContracts.API.V3.PhoneNumbers {
    public enum Request {}
}

extension TwilioRoutesContracts.API.V3.PhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("voiceRegion")
        public var voiceRegion: String?
        @Named("messagingRegion")
        public var messagingRegion: String?
        @Named("friendlyName")
        public var friendlyName: String?

        public init(voiceRegion: String? = nil, messagingRegion: String? = nil, friendlyName: String? = nil) {
            self.voiceRegion = voiceRegion
            self.messagingRegion = messagingRegion
            self.friendlyName = friendlyName
        }
    }
}
