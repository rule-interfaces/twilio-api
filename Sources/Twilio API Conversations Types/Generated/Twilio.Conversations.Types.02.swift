public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ConfigurationWebhook: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var method: Twilio.Conversations.V1ConfigurationWebhook.Method?
        public var filters: [String]?
        public var preWebhookUrl: String?
        public var postWebhookUrl: String?
        public var target: Twilio.Conversations.V1ConfigurationWebhook.Target?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            method: Twilio.Conversations.V1ConfigurationWebhook.Method? = nil,
            filters: [String]? = nil,
            preWebhookUrl: String? = nil,
            postWebhookUrl: String? = nil,
            target: Twilio.Conversations.V1ConfigurationWebhook.Target? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.method = method
            self.filters = filters
            self.preWebhookUrl = preWebhookUrl
            self.postWebhookUrl = postWebhookUrl
            self.target = target
            self.url = url
        }
    }
}

extension Twilio.Conversations.V1ConfigurationWebhook.Method {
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

extension Twilio.Conversations.V1ConfigurationWebhook.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "webhook": .webhook
            case "flex": .flex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .webhook: "webhook"
        case .flex: "flex"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V1ConfigurationWebhook {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Conversations.V1ConfigurationWebhook {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webhook
        case flex
        case other(String)
    }
}
