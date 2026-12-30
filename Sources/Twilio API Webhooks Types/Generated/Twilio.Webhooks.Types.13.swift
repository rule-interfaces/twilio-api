public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesList: Hashable, Sendable, JSON.Coded {
        public var rules: [Twilio.Webhooks.Rule]?
        public var meta: Twilio.Webhooks.PaginationMeta?

        public init(rules: [Twilio.Webhooks.Rule]? = nil, meta: Twilio.Webhooks.PaginationMeta? = nil) {
            self.rules = rules
            self.meta = meta
        }
    }
}
