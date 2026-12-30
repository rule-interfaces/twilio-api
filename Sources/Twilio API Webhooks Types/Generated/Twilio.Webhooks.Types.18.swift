public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationsList: Hashable, Sendable, JSON.Coded {
        public var operations: [Twilio.Webhooks.Operation]?
        public var meta: Twilio.Webhooks.PaginationMeta?

        public init(operations: [Twilio.Webhooks.Operation]? = nil, meta: Twilio.Webhooks.PaginationMeta? = nil) {
            self.operations = operations
            self.meta = meta
        }
    }
}
