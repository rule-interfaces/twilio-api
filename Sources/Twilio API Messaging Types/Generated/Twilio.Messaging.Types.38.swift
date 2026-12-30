public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppleTypingIndicatorRequest: Hashable, Sendable, JSON.Coded {
        public let channel: Twilio.Messaging.AppleTypingIndicatorRequest.Channel
        public var from: String
        public var to: String
        public var event: Twilio.Messaging.AppleTypingIndicatorRequest.Event?

        public init(from: String, to: String, event: Twilio.Messaging.AppleTypingIndicatorRequest.Event? = nil) {
            self.from = from
            self.to = to
            self.event = event
            self.channel = .apple
        }

        private init(channel: Twilio.Messaging.AppleTypingIndicatorRequest.Channel, from: String, to: String, event: Twilio.Messaging.AppleTypingIndicatorRequest.Event?) {
            self.channel = channel
            self.from = from
            self.to = to
            self.event = event
        }
    }
}

extension Twilio.Messaging.AppleTypingIndicatorRequest.Channel {
    public var description: String { rawValue }
}

extension Twilio.Messaging.AppleTypingIndicatorRequest.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "START": .start
            case "END": .end
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "START"
        case .end: "END"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.AppleTypingIndicatorRequest {
    public enum Channel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apple = "APPLE"
    }
}

extension Twilio.Messaging.AppleTypingIndicatorRequest {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case end
        case other(String)
    }
}
