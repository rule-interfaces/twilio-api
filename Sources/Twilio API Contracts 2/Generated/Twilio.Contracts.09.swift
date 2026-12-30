public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio
public import Twilio_API_Types

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            func get(
                accountSid: String,
                recordingSid: String,
                addOnResultSid: String,
                payloadSid: String
            ) async throws(Twilio.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.RecordingAddOnResultPayloadData?>
        }
    }
}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Data: HTTP.Interface {}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Data.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Recordings"
        \.recordingSid
        "AddOnResults"
        \.addOnResultSid
        "Payloads"
        \.payloadSid
        "Data.json"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Twilio.RecordingAddOnResultPayloadData.Codec>>>, Twilio.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Twilio.RecordingAddOnResultPayloadData.coder)), redirects: true), or: Twilio.Failure.refusal)
    }
}
