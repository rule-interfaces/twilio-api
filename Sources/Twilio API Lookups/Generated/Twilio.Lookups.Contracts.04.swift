import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Lookups_Types

extension TwilioLookupsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            var overrides: TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides { get }
            func get(phoneNumber: String, _ query: TwilioLookupsContracts.API.V2.PhoneNumbers.Request.GetQuery) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.LookupResponse
        }
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers: HTTP.Interface {}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/PhoneNumbers"
        \.phoneNumber
        HTTP.Query.form(TwilioLookupsContracts.API.V2.PhoneNumbers.Request.GetQuery.self)
    }
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers {
    public enum Request {}
}

extension TwilioLookupsContracts.API.V2.PhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("Fields")
        public var fields: String?
        @Named("CountryCode")
        public var countryCode: String?
        @Named("FirstName")
        public var firstName: String?
        @Named("LastName")
        public var lastName: String?
        @Named("AddressLine1")
        public var addressLine1: String?
        @Named("AddressLine2")
        public var addressLine2: String?
        @Named("City")
        public var city: String?
        @Named("State")
        public var state: String?
        @Named("PostalCode")
        public var postalCode: String?
        @Named("AddressCountryCode")
        public var addressCountryCode: String?
        @Named("NationalId")
        public var nationalId: String?
        @Named("DateOfBirth")
        public var dateOfBirth: String?
        @Named("LastVerifiedDate")
        public var lastVerifiedDate: String?
        @Named("VerificationSid")
        public var verificationSid: String?
        @Named("PartnerSubId")
        public var partnerSubId: String?

        public init(
            fields: String? = nil,
            countryCode: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            city: String? = nil,
            state: String? = nil,
            postalCode: String? = nil,
            addressCountryCode: String? = nil,
            nationalId: String? = nil,
            dateOfBirth: String? = nil,
            lastVerifiedDate: String? = nil,
            verificationSid: String? = nil,
            partnerSubId: String? = nil
        ) {
            self.fields = fields
            self.countryCode = countryCode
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
            self.lastVerifiedDate = lastVerifiedDate
            self.verificationSid = verificationSid
            self.partnerSubId = partnerSubId
        }
    }
}
