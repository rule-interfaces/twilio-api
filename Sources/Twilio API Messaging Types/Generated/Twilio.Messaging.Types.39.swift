import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RcsTypingIndicatorRequest: Hashable, Sendable, JSON.Coded {
        public let channel: Twilio.Messaging.RcsTypingIndicatorRequest.Channel
        public var from: String
        public var to: String
        @Absent(Twilio.Messaging.RcsTypingIndicatorRequest.Event.start)
        public let event: Twilio.Messaging.RcsTypingIndicatorRequest.Event

        public init(from: String, to: String) {
            self.from = from
            self.to = to
            self.channel = .rcs
            self.event = .start
        }

        private init(channel: Twilio.Messaging.RcsTypingIndicatorRequest.Channel, from: String, to: String, event: Twilio.Messaging.RcsTypingIndicatorRequest.Event) {
            self.channel = channel
            self.from = from
            self.to = to
            self.event = event
        }
    }
}

extension Twilio.Messaging.RcsTypingIndicatorRequest.Channel {
    public var description: String { rawValue }
}

extension Twilio.Messaging.RcsTypingIndicatorRequest.Event {
    public var description: String { rawValue }
}

extension Twilio.Messaging.RcsTypingIndicatorRequest {
    public enum Channel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rcs = "RCS"
    }
}

extension Twilio.Messaging.RcsTypingIndicatorRequest {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case start = "START"
    }
}
