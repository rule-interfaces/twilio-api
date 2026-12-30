public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioText: Hashable, Sendable, JSON.Coded {
        public var body: String

        public init(body: String) {
            self.body = body
        }
    }
}
