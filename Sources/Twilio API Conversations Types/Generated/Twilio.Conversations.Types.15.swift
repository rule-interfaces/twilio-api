public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceConfigurationServiceWebhookConfiguration: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var chatServiceSid: String?
        public var preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var filters: [String]?
        public var method: Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration.Method?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            filters: [String]? = nil,
            method: Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration.Method? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.preWebhookUrl = preWebhookUrl
            self.postWebhookUrl = postWebhookUrl
            self.filters = filters
            self.method = method
            self.url = url
        }
    }
}

extension Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
