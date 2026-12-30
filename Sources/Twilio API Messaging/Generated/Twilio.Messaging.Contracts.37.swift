public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V3.Indicators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Typing: Typing.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Twilio.Messaging.TypingIndicatorRequest) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V3.Indicators.Typing.Reply.Create
        }
    }
}

extension TwilioMessagingContracts.API.V3.Indicators.Typing: HTTP.Interface {}

extension TwilioMessagingContracts.API.V3.Indicators.Typing.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/Indicators/Typing.json"
        HTTP.Body.json(Twilio.Messaging.TypingIndicatorRequest.self)
    }
}

extension TwilioMessagingContracts.API.V3.Indicators.Typing {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V3.Indicators.Typing.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var success: Bool?

        public init(success: Bool? = nil) {
            self.success = success
        }
    }
}
