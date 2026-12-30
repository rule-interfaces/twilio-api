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
public import Twilio_API_Video_Types

extension TwilioVideoContracts.API.V1.Rooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecordingRules: RecordingRules.Interface, Sendable {
        public protocol Interface {
            func get(roomSid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomRecordingRule
            func update(roomSid: String, _ request: TwilioVideoContracts.API.V1.Rooms.RecordingRules.Request.Update) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomRecordingRule
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.RecordingRules: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.Rooms.RecordingRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "RecordingRules"
    }
}

extension TwilioVideoContracts.API.V1.Rooms.RecordingRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Rooms"
        \.roomSid
        "RecordingRules"
        HTTP.Body.form(TwilioVideoContracts.API.V1.Rooms.RecordingRules.Request.Update.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.RecordingRules {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.Rooms.RecordingRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Rules")
        public var rules: [String: String]?

        public init(rules: [String: String]? = nil) {
            self.rules = rules
        }
    }
}
