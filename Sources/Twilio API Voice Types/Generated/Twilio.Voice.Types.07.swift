public import JSON
public import JSON_Macros

extension Twilio.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DialingPermissionsCountryBulkUpdate: Hashable, Sendable, JSON.Coded {
        public var updateCount: Int64?
        public var updateRequest: String?

        public init(updateCount: Int64? = nil, updateRequest: String? = nil) {
            self.updateCount = updateCount
            self.updateRequest = updateRequest
        }
    }
}
