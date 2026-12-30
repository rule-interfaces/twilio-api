public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoSignature: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Webhooks.NoSignature.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: Twilio.Webhooks.NoSignature.TypeValue) {
            self.type = type
        }
    }
}

extension Twilio.Webhooks.NoSignature.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.NoSignature {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none = "NONE"
    }
}
