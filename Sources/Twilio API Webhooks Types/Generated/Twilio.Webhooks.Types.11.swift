import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EdgeZones: Hashable, Sendable, JSON.Coded {
        public var zones: [String]
        @Named("allowZoneFallback")
        public var allowZoneFallback: Bool?

        public init(zones: [String], allowZoneFallback: Bool? = nil) {
            self.zones = zones
            self.allowZoneFallback = allowZoneFallback
        }
    }
}
