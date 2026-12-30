public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EdgeLocation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var city: String
        public var country: String

        public init(id: String, city: String, country: String) {
            self.id = id
            self.city = city
            self.country = country
        }
    }
}
