import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortingAddress: Hashable, Sendable, JSON.Coded {
        public var street: String
        public var city: String
        public var state: String
        public var zip: String
        public var country: String
        @Named("street_2")
        public var street2: String?

        public init(street: String, city: String, state: String, zip: String, country: String, street2: String? = nil) {
            self.street = street
            self.city = city
            self.state = state
            self.zip = zip
            self.country = country
            self.street2 = street2
        }
    }
}
