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
public import Twilio_API_Trunking_Types

extension TwilioTrunkingContracts.API.V1.Trunks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recording: Recording.Interface, Sendable {
        public protocol Interface {
            func get(trunkSid: String) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkRecording
            func update(trunkSid: String, _ request: TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkRecording
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording: HTTP.Interface {}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Trunks"
        \.trunkSid
        "Recording"
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Trunks"
        \.trunkSid
        "Recording"
        HTTP.Body.form(TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording {
    public enum Request {}
}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Mode")
        public var mode: TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.Mode?
        @Named("Trim")
        public var trim: TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.Trim?

        public init(mode: TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.Mode? = nil, trim: TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.Trim? = nil) {
            self.mode = mode
            self.trim = trim
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.Mode {
    public var description: String { rawValue }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.Trim {
    public var description: String { rawValue }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case doNotRecord = "do-not-record"
        case recordFromRinging = "record-from-ringing"
        case recordFromAnswer = "record-from-answer"
        case recordFromRingingDual = "record-from-ringing-dual"
        case recordFromAnswerDual = "record-from-answer-dual"
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update {
    public enum Trim: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case trimSilence = "trim-silence"
        case doNotTrim = "do-not-trim"
    }
}
