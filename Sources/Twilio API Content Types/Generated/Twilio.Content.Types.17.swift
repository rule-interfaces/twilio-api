public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioCarousel: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var cards: [Twilio.Content.CarouselCard]

        public init(body: String, cards: [Twilio.Content.CarouselCard]) {
            self.body = body
            self.cards = cards
        }
    }
}
