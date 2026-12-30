public import JSON

extension Twilio.Messaging {
    public enum TypingIndicatorRequest: Hashable, Sendable, JSON.Coded {
        indirect case whatsAppTypingIndicatorRequest(Twilio.Messaging.WhatsAppTypingIndicatorRequest)
        indirect case appleTypingIndicatorRequest(Twilio.Messaging.AppleTypingIndicatorRequest)
        indirect case rcsTypingIndicatorRequest(Twilio.Messaging.RcsTypingIndicatorRequest)
        case other(JSON)
    }
}

extension Twilio.Messaging.TypingIndicatorRequest {
    public static var coder: Twilio.Messaging.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["channel"] == .string("RCS") && json["event"] == .string("START") {
                    return .rcsTypingIndicatorRequest(try Twilio.Messaging.RcsTypingIndicatorRequest.coder.parse(json: json))
                }
                if json.isObject && json["channel"] == .string("APPLE") { return .appleTypingIndicatorRequest(try Twilio.Messaging.AppleTypingIndicatorRequest.coder.parse(json: json)) }
                if json.isObject && json["channel"] == .string("WHATSAPP") { return .whatsAppTypingIndicatorRequest(try Twilio.Messaging.WhatsAppTypingIndicatorRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .whatsAppTypingIndicatorRequest(let value): try Twilio.Messaging.WhatsAppTypingIndicatorRequest.coder.json(value)
                case .appleTypingIndicatorRequest(let value): try Twilio.Messaging.AppleTypingIndicatorRequest.coder.json(value)
                case .rcsTypingIndicatorRequest(let value): try Twilio.Messaging.RcsTypingIndicatorRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
