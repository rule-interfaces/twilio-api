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

extension TwilioConversationsContracts1.V1.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationWebhook
            func update(_ request: TwilioConversationsContracts1.V1.Configuration.Webhooks.Request.Update) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationWebhook
        }
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Webhooks: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Configuration.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Configuration/Webhooks"
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Configuration/Webhooks"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Configuration.Webhooks.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Webhooks {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Configuration.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Method")
        public var method: String?
        @Named("Filters")
        public var filters: [String]?
        @Named("PreWebhookUrl")
        public var preWebhookUrl: String?
        @Named("PostWebhookUrl")
        public var postWebhookUrl: String?
        @Named("Target")
        public var target: TwilioConversationsContracts1.V1.Configuration.Webhooks.Request.Update.Target?

        public init(
            method: String? = nil,
            filters: [String]? = nil,
            preWebhookUrl: String? = nil,
            postWebhookUrl: String? = nil,
            target: TwilioConversationsContracts1.V1.Configuration.Webhooks.Request.Update.Target? = nil
        ) {
            self.method = method
            self.filters = filters
            self.preWebhookUrl = preWebhookUrl
            self.postWebhookUrl = postWebhookUrl
            self.target = target
        }
    }
}

extension TwilioConversationsContracts1.V1.Configuration.Webhooks.Request.Update.Target {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Configuration.Webhooks.Request.Update {
    public enum Target: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case webhook
        case flex
    }
}
