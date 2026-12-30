public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioCallToAction: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var actions: [Twilio.Content.CallToActionAction]

        public init(body: String, actions: [Twilio.Content.CallToActionAction]) {
            self.body = body
            self.actions = actions
        }
    }
}
