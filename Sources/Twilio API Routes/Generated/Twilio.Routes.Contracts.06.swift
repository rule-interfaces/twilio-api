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
    public struct ShortCodes: ShortCodes.Interface, Sendable {
        public protocol Interface {
            func get(isoCountryCode: String, shortCode: String) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V3ShortCode
            func update(isoCountryCode: String, shortCode: String, _ request: TwilioRoutesContracts.API.V3.ShortCodes.Request.Update) async throws(Twilio.Routes.Failure) -> Twilio.Routes.V3ShortCode
        }
    }
}

extension TwilioRoutesContracts.API.V3.ShortCodes: HTTP.Interface {}

extension TwilioRoutesContracts.API.V3.ShortCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ShortCodes"
        \.isoCountryCode
        \.shortCode
    }
}

extension TwilioRoutesContracts.API.V3.ShortCodes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ShortCodes"
        \.isoCountryCode
        \.shortCode
        HTTP.Body.form(TwilioRoutesContracts.API.V3.ShortCodes.Request.Update.self)
    }
}

extension TwilioRoutesContracts.API.V3.ShortCodes {
    public enum Request {}
}

extension TwilioRoutesContracts.API.V3.ShortCodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("messagingRegion")
        public var messagingRegion: String?
        @Named("friendlyName")
        public var friendlyName: String?

        public init(messagingRegion: String? = nil, friendlyName: String? = nil) {
            self.messagingRegion = messagingRegion
            self.friendlyName = friendlyName
        }
    }
}
