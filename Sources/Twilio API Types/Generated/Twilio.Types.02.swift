public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var city: String?
        public var customerName: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var friendlyName: String?
        public var isoCountry: String?
        public var postalCode: String?
        public var region: String?
        public var sid: String?
        public var street: String?
        public var uri: String?
        public var emergencyEnabled: Bool?
        public var validated: Bool?
        public var verified: Bool?
        public var streetSecondary: String?

        public init(
            accountSid: String? = nil,
            city: String? = nil,
            customerName: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            friendlyName: String? = nil,
            isoCountry: String? = nil,
            postalCode: String? = nil,
            region: String? = nil,
            sid: String? = nil,
            street: String? = nil,
            uri: String? = nil,
            emergencyEnabled: Bool? = nil,
            validated: Bool? = nil,
            verified: Bool? = nil,
            streetSecondary: String? = nil
        ) {
            self.accountSid = accountSid
            self.city = city
            self.customerName = customerName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.isoCountry = isoCountry
            self.postalCode = postalCode
            self.region = region
            self.sid = sid
            self.street = street
            self.uri = uri
            self.emergencyEnabled = emergencyEnabled
            self.validated = validated
            self.verified = verified
            self.streetSecondary = streetSecondary
        }
    }
}
