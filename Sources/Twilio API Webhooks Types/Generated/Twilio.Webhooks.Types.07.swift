public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingsList: Hashable, Sendable, JSON.Coded {
        public var settings: [Twilio.Webhooks.Setting]?
        public var meta: Twilio.Webhooks.PaginationMeta?

        public init(settings: [Twilio.Webhooks.Setting]? = nil, meta: Twilio.Webhooks.PaginationMeta? = nil) {
            self.settings = settings
            self.meta = meta
        }
    }
}
