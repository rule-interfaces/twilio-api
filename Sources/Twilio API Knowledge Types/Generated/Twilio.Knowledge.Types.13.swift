public import JSON
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextSourceDetails: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Knowledge.TextSourceDetails.TypeValue
        public var content: String

        public init(content: String) {
            self.content = content
            self.type = .text
        }

        private init(type: Twilio.Knowledge.TextSourceDetails.TypeValue, content: String) {
            self.type = type
            self.content = content
        }
    }
}

extension Twilio.Knowledge.TextSourceDetails.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Knowledge.TextSourceDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text = "Text"
    }
}
