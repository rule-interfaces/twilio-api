import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Chat_Types

extension TwilioChatContracts.API.V3.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            func update(
                serviceSid: String,
                sid: String,
                _ headers: TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders,
                _ request: TwilioChatContracts.API.V3.Services.Channels.Request.Update
            ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V3Channel
        }
    }
}

extension TwilioChatContracts.API.V3.Services.Channels: HTTP.Interface {}

extension TwilioChatContracts.API.V3.Services.Channels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/Services"
        \.serviceSid
        "Channels"
        \.sid
        HTTP.Header.record(TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioChatContracts.API.V3.Services.Channels.Request.Update.self)
    }
}

extension TwilioChatContracts.API.V3.Services.Channels {
    public enum Request {}
}

extension TwilioChatContracts.API.V3.Services.Channels.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioChatContracts.API.V3.Services.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: TwilioChatContracts.API.V3.Services.Channels.Request.Update.TypeValue?
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String?

        public init(type: TwilioChatContracts.API.V3.Services.Channels.Request.Update.TypeValue? = nil, messagingServiceSid: String? = nil) {
            self.type = type
            self.messagingServiceSid = messagingServiceSid
        }
    }
}

extension TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioChatContracts.API.V3.Services.Channels.Request.Update.TypeValue {
    public var description: String { rawValue }
}

extension TwilioChatContracts.API.V3.Services.Channels.Request.Update {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `public`
        case `private`
    }
}
