public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioQuickReply: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var actions: [Twilio.Content.QuickReplyAction]

        public init(body: String, actions: [Twilio.Content.QuickReplyAction]) {
            self.body = body
            self.actions = actions
        }
    }
}
