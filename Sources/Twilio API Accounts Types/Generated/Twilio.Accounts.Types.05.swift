public import JSON
public import JSON_Macros

extension Twilio.Accounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkContacts: Hashable, Sendable, JSON.Coded {
        public var items: JSON?

        public init(items: JSON? = nil) {
            self.items = items
        }
    }
}
