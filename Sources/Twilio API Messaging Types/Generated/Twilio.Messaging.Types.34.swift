public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelsSenderProperties: Hashable, Sendable, JSON.Coded {
        public var qualityRating: String?
        public var messagingLimit: String?

        public init(qualityRating: String? = nil, messagingLimit: String? = nil) {
            self.qualityRating = qualityRating
            self.messagingLimit = messagingLimit
        }
    }
}
