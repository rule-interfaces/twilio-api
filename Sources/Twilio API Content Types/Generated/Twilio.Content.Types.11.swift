public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioLocation: Hashable, Sendable, JSON.Coded {
        public var latitude: Double
        public var longitude: Double
        public var label: String?
        public var id: String?
        public var address: String?

        public init(latitude: Double, longitude: Double, label: String? = nil, id: String? = nil, address: String? = nil) {
            self.latitude = latitude
            self.longitude = longitude
            self.label = label
            self.id = id
            self.address = address
        }
    }
}
