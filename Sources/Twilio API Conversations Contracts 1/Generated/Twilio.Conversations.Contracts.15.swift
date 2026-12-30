public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1.Services.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func get(chatServiceSid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration
            func update(
                chatServiceSid: String,
                _ request: TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Webhooks: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Configuration/Webhooks"
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Configuration/Webhooks"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Webhooks {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("PreWebhookUrl")
        public var preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("PostWebhookUrl")
        public var postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Filters")
        public var filters: [String]?
        @Named("Method")
        public var method: String?

        public init(preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, filters: [String]? = nil, method: String? = nil) {
            self.preWebhookUrl = preWebhookUrl
            self.postWebhookUrl = postWebhookUrl
            self.filters = filters
            self.method = method
        }
    }
}
