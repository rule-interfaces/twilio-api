public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsappCard: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var footer: String?
        public var media: [String]?
        public var headerText: String?
        public var actions: [Twilio.Content.CardAction]?

        public init(body: String, footer: String? = nil, media: [String]? = nil, headerText: String? = nil, actions: [Twilio.Content.CardAction]? = nil) {
            self.body = body
            self.footer = footer
            self.media = media
            self.headerText = headerText
            self.actions = actions
        }
    }
}
