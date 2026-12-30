public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioCard: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var subtitle: String?
        public var media: [String]?
        public var actions: [Twilio.Content.CardAction]?

        public init(title: String? = nil, subtitle: String? = nil, media: [String]? = nil, actions: [Twilio.Content.CardAction]? = nil) {
            self.title = title
            self.subtitle = subtitle
            self.media = media
            self.actions = actions
        }
    }
}
