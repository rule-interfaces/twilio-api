import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthProfileList: Hashable, Sendable, JSON.Coded {
        @Named("authProfiles")
        public var authProfiles: [Twilio.Webhooks.AuthProfileSummary]?
        public var meta: Twilio.Webhooks.PaginationMeta?

        public init(authProfiles: [Twilio.Webhooks.AuthProfileSummary]? = nil, meta: Twilio.Webhooks.PaginationMeta? = nil) {
            self.authProfiles = authProfiles
            self.meta = meta
        }
    }
}
