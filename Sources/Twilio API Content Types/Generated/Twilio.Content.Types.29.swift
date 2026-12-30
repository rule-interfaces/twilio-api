public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarouselCard: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var media: String
        public var actions: [Twilio.Content.CarouselAction]
        public var title: String?

        public init(body: String, media: String, actions: [Twilio.Content.CarouselAction], title: String? = nil) {
            self.body = body
            self.media = media
            self.actions = actions
            self.title = title
        }
    }
}
