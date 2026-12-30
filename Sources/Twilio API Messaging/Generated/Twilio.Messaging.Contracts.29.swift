import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V2.Indicators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Typing: Typing.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TwilioMessagingContracts.API.V2.Indicators.Typing.Request.Create
            ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V2.Indicators.Typing.Reply.Create
        }
    }
}

extension TwilioMessagingContracts.API.V2.Indicators.Typing: HTTP.Interface {}

extension TwilioMessagingContracts.API.V2.Indicators.Typing.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Indicators/Typing.json"
        HTTP.Body.form(TwilioMessagingContracts.API.V2.Indicators.Typing.Request.Create.self)
    }
}

extension TwilioMessagingContracts.API.V2.Indicators.Typing {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V2.Indicators.Typing.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public let channel: TwilioMessagingContracts.API.V2.Indicators.Typing.Request.Create.Channel
        @Named("messageId")
        public var messageId: String

        public init(messageId: String) {
            self.messageId = messageId
            self.channel = .whatsapp
        }

        private init(channel: TwilioMessagingContracts.API.V2.Indicators.Typing.Request.Create.Channel, messageId: String) {
            self.channel = channel
            self.messageId = messageId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Indicators.Typing {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V2.Indicators.Typing.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var success: Bool?

        public init(success: Bool? = nil) {
            self.success = success
        }
    }
}

extension TwilioMessagingContracts.API.V2.Indicators.Typing.Request.Create.Channel {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V2.Indicators.Typing.Request.Create {
    public enum Channel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case whatsapp
    }
}
