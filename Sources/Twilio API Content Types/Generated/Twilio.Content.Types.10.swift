public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioMedia: Hashable, Sendable, JSON.Coded {
        public var media: [String]
        public var body: String?

        public init(media: [String], body: String? = nil) {
            self.media = media
            self.body = body
        }
    }
}
