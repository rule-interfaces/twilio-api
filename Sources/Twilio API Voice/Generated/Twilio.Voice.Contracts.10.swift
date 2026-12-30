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
public import Twilio_API_Voice_Types

extension TwilioVoiceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Voice.Failure) -> Twilio.Voice.DialingPermissionsSettings
            func update(_ request: TwilioVoiceContracts.API.V1.Settings.Request.Update) async throws(Twilio.Voice.Failure) -> Twilio.Voice.DialingPermissionsSettings
        }
    }
}

extension TwilioVoiceContracts.API.V1.Settings: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Settings"
    }
}

extension TwilioVoiceContracts.API.V1.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Settings"
        HTTP.Body.form(TwilioVoiceContracts.API.V1.Settings.Request.Update.self)
    }
}

extension TwilioVoiceContracts.API.V1.Settings {
    public enum Request {}
}

extension TwilioVoiceContracts.API.V1.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("DialingPermissionsInheritance")
        public var dialingPermissionsInheritance: Bool?

        public init(dialingPermissionsInheritance: Bool? = nil) {
            self.dialingPermissionsInheritance = dialingPermissionsInheritance
        }
    }
}
