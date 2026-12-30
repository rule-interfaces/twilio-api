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

extension TwilioConversationsContracts1.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var notifications: TwilioConversationsContracts1.V1.Services.Configuration.Notifications { get }
            var webhooks: TwilioConversationsContracts1.V1.Services.Configuration.Webhooks { get }
            func get(chatServiceSid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfiguration
            func update(
                chatServiceSid: String,
                _ request: TwilioConversationsContracts1.V1.Services.Configuration.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfiguration
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Configuration"
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Configuration"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Configuration.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("DefaultConversationCreatorRoleSid")
        public var defaultConversationCreatorRoleSid: String?
        @Named("DefaultConversationRoleSid")
        public var defaultConversationRoleSid: String?
        @Named("DefaultChatServiceRoleSid")
        public var defaultChatServiceRoleSid: String?
        @Named("ReachabilityEnabled")
        public var reachabilityEnabled: Bool?

        public init(defaultConversationCreatorRoleSid: String? = nil, defaultConversationRoleSid: String? = nil, defaultChatServiceRoleSid: String? = nil, reachabilityEnabled: Bool? = nil) {
            self.defaultConversationCreatorRoleSid = defaultConversationCreatorRoleSid
            self.defaultConversationRoleSid = defaultConversationRoleSid
            self.defaultChatServiceRoleSid = defaultChatServiceRoleSid
            self.reachabilityEnabled = reachabilityEnabled
        }
    }
}
