public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationAction: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Content.AuthenticationAction.TypeValue
        public var copyCodeText: String

        public init(copyCodeText: String) {
            self.copyCodeText = copyCodeText
            self.type = .copyCode
        }

        private init(type: Twilio.Content.AuthenticationAction.TypeValue, copyCodeText: String) {
            self.type = type
            self.copyCodeText = copyCodeText
        }
    }
}

extension Twilio.Content.AuthenticationAction.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Content.AuthenticationAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case copyCode = "COPY_CODE"
    }
}
