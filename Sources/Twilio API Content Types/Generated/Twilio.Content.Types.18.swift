public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioFlows: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var buttonText: String
        public var pages: [Twilio.Content.FlowsPage]
        public var type: String
        public var subtitle: String?
        public var mediaUrl: String?

        public init(body: String, buttonText: String, pages: [Twilio.Content.FlowsPage], type: String, subtitle: String? = nil, mediaUrl: String? = nil) {
            self.body = body
            self.buttonText = buttonText
            self.pages = pages
            self.type = type
            self.subtitle = subtitle
            self.mediaUrl = mediaUrl
        }
    }
}
