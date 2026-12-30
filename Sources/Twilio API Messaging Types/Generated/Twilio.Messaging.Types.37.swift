import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTypingIndicatorRequest: Hashable, Sendable, JSON.Coded {
        public let channel: Twilio.Messaging.WhatsAppTypingIndicatorRequest.Channel
        @Named("messageId")
        public var messageId: String

        public init(messageId: String) {
            self.messageId = messageId
            self.channel = .whatsapp
        }

        private init(channel: Twilio.Messaging.WhatsAppTypingIndicatorRequest.Channel, messageId: String) {
            self.channel = channel
            self.messageId = messageId
        }
    }
}

extension Twilio.Messaging.WhatsAppTypingIndicatorRequest.Channel {
    public var description: String { rawValue }
}

extension Twilio.Messaging.WhatsAppTypingIndicatorRequest {
    public enum Channel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case whatsapp = "WHATSAPP"
    }
}
