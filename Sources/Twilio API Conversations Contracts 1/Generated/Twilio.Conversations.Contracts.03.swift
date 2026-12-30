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
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var addresses: TwilioConversationsContracts1.V1.Configuration.Addresses { get }
            var webhooks: TwilioConversationsContracts1.V1.Configuration.Webhooks { get }
            func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Configuration
            func update(_ request: TwilioConversationsContracts1.V1.Configuration.Request.Update) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Configuration
        }
    }
}

extension TwilioConversationsContracts1.V1.Configuration: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Configuration"
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Configuration"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Configuration.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Configuration {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("DefaultChatServiceSid")
        public var defaultChatServiceSid: String?
        @Named("DefaultMessagingServiceSid")
        public var defaultMessagingServiceSid: String?
        @Named("DefaultInactiveTimer")
        public var defaultInactiveTimer: String?
        @Named("DefaultClosedTimer")
        public var defaultClosedTimer: String?

        public init(defaultChatServiceSid: String? = nil, defaultMessagingServiceSid: String? = nil, defaultInactiveTimer: String? = nil, defaultClosedTimer: String? = nil) {
            self.defaultChatServiceSid = defaultChatServiceSid
            self.defaultMessagingServiceSid = defaultMessagingServiceSid
            self.defaultInactiveTimer = defaultInactiveTimer
            self.defaultClosedTimer = defaultClosedTimer
        }
    }
}
