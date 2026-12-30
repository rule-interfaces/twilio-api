import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EdgeZone: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("friendlyName")
        public var friendlyName: String
        public var description: String
        @Named("edgeLocations")
        public var edgeLocations: [Twilio.Webhooks.EdgeLocation]

        public init(id: String, friendlyName: String, description: String, edgeLocations: [Twilio.Webhooks.EdgeLocation]) {
            self.id = id
            self.friendlyName = friendlyName
            self.description = description
            self.edgeLocations = edgeLocations
        }
    }
}
