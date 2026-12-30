public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Intelligence.Action.TypeValue
        public let method: Twilio.Intelligence.Action.Method
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
            self.type = .webhook
            self.method = .post
        }

        private init(type: Twilio.Intelligence.Action.TypeValue, method: Twilio.Intelligence.Action.Method, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.method = method
            self.url = url
        }
    }
}

extension Twilio.Intelligence.Action.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Intelligence.Action.Method {
    public var description: String { rawValue }
}

extension Twilio.Intelligence.Action {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook = "WEBHOOK"
    }
}

extension Twilio.Intelligence.Action {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case post = "POST"
    }
}
