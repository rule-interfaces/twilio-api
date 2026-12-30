import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EdgeZonesList: Hashable, Sendable, JSON.Coded {
        @Named("edgeZones")
        public var edgeZones: [Twilio.Webhooks.EdgeZone]
        public var meta: Twilio.Webhooks.PaginationMeta?

        public init(edgeZones: [Twilio.Webhooks.EdgeZone], meta: Twilio.Webhooks.PaginationMeta? = nil) {
            self.edgeZones = edgeZones
            self.meta = meta
        }
    }
}
