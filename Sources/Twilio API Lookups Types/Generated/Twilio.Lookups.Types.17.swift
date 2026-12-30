public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityMatchParameters: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var addressLine1: String?
        public var addressLine2: String?
        public var city: String?
        public var state: String?
        public var postalCode: String?
        public var addressCountryCode: String?
        public var nationalId: String?
        public var dateOfBirth: String?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            city: String? = nil,
            state: String? = nil,
            postalCode: String? = nil,
            addressCountryCode: String? = nil,
            nationalId: String? = nil,
            dateOfBirth: String? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.city = city
            self.state = state
            self.postalCode = postalCode
            self.addressCountryCode = addressCountryCode
            self.nationalId = nationalId
            self.dateOfBirth = dateOfBirth
        }
    }
}
