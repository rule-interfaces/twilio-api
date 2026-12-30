public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}
