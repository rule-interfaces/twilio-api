public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2StatusCallbackConfig: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var method: Twilio.Conversations.V2StatusCallbackConfig.Method?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: Twilio.Conversations.V2StatusCallbackConfig.Method? = nil) {
            self.url = url
            self.method = method
        }
    }
}

extension Twilio.Conversations.V2StatusCallbackConfig.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST": .post
            case "GET": .get
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "POST"
        case .get: "GET"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V2StatusCallbackConfig {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case get
        case other(String)
    }
}
