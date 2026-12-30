public import JSON
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsConversations: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var conversationId: String?
        public var segmentCount: Int64?
        public var segments: [JSON]?

        public init(accountId: String? = nil, conversationId: String? = nil, segmentCount: Int64? = nil, segments: [JSON]? = nil) {
            self.accountId = accountId
            self.conversationId = conversationId
            self.segmentCount = segmentCount
            self.segments = segments
        }
    }
}
