import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedKeysList: Hashable, Sendable, JSON.Coded {
        @Named("sharedKeys")
        public var sharedKeys: [Twilio.Webhooks.SharedKeySummary]?
        public var meta: Twilio.Webhooks.PaginationMeta?

        public init(sharedKeys: [Twilio.Webhooks.SharedKeySummary]? = nil, meta: Twilio.Webhooks.PaginationMeta? = nil) {
            self.sharedKeys = sharedKeys
            self.meta = meta
        }
    }
}
