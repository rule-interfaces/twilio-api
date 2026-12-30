public import JSON
public import JSON_Macros

extension Twilio.Bulkexports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportDay: Hashable, Sendable, JSON.Coded {
        public var day: String?
        public var size: Int64?
        public var createDate: String?
        public var friendlyName: String?
        public var resourceType: String?

        public init(day: String? = nil, size: Int64? = nil, createDate: String? = nil, friendlyName: String? = nil, resourceType: String? = nil) {
            self.day = day
            self.size = size
            self.createDate = createDate
            self.friendlyName = friendlyName
            self.resourceType = resourceType
        }
    }
}
