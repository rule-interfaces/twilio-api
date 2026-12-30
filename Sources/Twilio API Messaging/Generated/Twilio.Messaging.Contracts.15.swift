public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivations: Deactivations.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TwilioMessagingContracts.API.V1.Deactivations.Request.GetQuery
            ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1Deactivation?>
        }
    }
}

extension TwilioMessagingContracts.API.V1.Deactivations: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Deactivations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Deactivations"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.Deactivations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Twilio.Messaging.V1Deactivation.Codec>>>, Twilio.Messaging.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Twilio.Messaging.V1Deactivation.coder)), redirects: true), or: Twilio.Messaging.Failure.refusal)
    }
}

extension TwilioMessagingContracts.API.V1.Deactivations {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Deactivations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("Date")
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.date = date
        }
    }
}
