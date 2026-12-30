public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentApprovalCreate: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var category: String?
        public var contentType: String?
        public var status: String?
        public var rejectionReason: String?
        public var allowCategoryChange: Bool?
        public var sendTtlSeconds: Int32?
        public var bidAmount: Int32?

        public init(
            name: String? = nil,
            category: String? = nil,
            contentType: String? = nil,
            status: String? = nil,
            rejectionReason: String? = nil,
            allowCategoryChange: Bool? = nil,
            sendTtlSeconds: Int32? = nil,
            bidAmount: Int32? = nil
        ) {
            self.name = name
            self.category = category
            self.contentType = contentType
            self.status = status
            self.rejectionReason = rejectionReason
            self.allowCategoryChange = allowCategoryChange
            self.sendTtlSeconds = sendTtlSeconds
            self.bidAmount = bidAmount
        }
    }
}
