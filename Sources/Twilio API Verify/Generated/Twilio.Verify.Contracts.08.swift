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
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AitProtection: AitProtection.Interface, Sendable {
        public protocol Interface {
            func get(serviceSid: String, channel: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceAitProtection
            func update(
                serviceSid: String,
                channel: String,
                _ request: TwilioVerifyContracts.API.V2.Services.AitProtection.Request.Update
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceAitProtection
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.AitProtection: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.AitProtection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "AitProtection"
        \.channel
    }
}

extension TwilioVerifyContracts.API.V2.Services.AitProtection.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/Services"
        \.serviceSid
        "AitProtection"
        \.channel
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.AitProtection.Request.Update.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.AitProtection {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.AitProtection.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("Enabled")
        public var enabled: Bool
        @Named("Mode")
        public var mode: TwilioVerifyContracts.API.V2.Services.AitProtection.Request.Update.Mode

        public init(enabled: Bool, mode: TwilioVerifyContracts.API.V2.Services.AitProtection.Request.Update.Mode) {
            self.enabled = enabled
            self.mode = mode
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.AitProtection.Request.Update.Mode {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.AitProtection.Request.Update {
    public enum Mode: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case basic
        case standard
        case max
    }
}
