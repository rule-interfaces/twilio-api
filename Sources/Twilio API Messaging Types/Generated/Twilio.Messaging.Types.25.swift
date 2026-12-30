public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelsSenderWebhook: Hashable, Sendable, JSON.Coded {
        public var callbackUrl: String?
        public var callbackMethod: Twilio.Messaging.V2ChannelsSenderWebhook.CallbackMethod?
        public var fallbackUrl: String?
        public var fallbackMethod: Twilio.Messaging.V2ChannelsSenderWebhook.FallbackMethod?
        public var statusCallbackUrl: String?
        public var statusCallbackMethod: String?

        public init(
            callbackUrl: String? = nil,
            callbackMethod: Twilio.Messaging.V2ChannelsSenderWebhook.CallbackMethod? = nil,
            fallbackUrl: String? = nil,
            fallbackMethod: Twilio.Messaging.V2ChannelsSenderWebhook.FallbackMethod? = nil,
            statusCallbackUrl: String? = nil,
            statusCallbackMethod: String? = nil
        ) {
            self.callbackUrl = callbackUrl
            self.callbackMethod = callbackMethod
            self.fallbackUrl = fallbackUrl
            self.fallbackMethod = fallbackMethod
            self.statusCallbackUrl = statusCallbackUrl
            self.statusCallbackMethod = statusCallbackMethod
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderWebhook.CallbackMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderWebhook.FallbackMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderWebhook {
    public enum CallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case put
        case other(String)
    }
}

extension Twilio.Messaging.V2ChannelsSenderWebhook {
    public enum FallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case put
        case other(String)
    }
}
