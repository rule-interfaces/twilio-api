public import JSON
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ContentText: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Conversations.V2ContentText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: Twilio.Conversations.V2ContentText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension Twilio.Conversations.V2ContentText.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Conversations.V2ContentText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text = "TEXT"
    }
}
