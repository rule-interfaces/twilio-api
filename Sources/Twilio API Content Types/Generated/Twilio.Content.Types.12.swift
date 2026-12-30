public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioListPicker: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var button: String
        public var items: [Twilio.Content.ListItem]

        public init(body: String, button: String, items: [Twilio.Content.ListItem]) {
            self.body = body
            self.button = button
            self.items = items
        }
    }
}
