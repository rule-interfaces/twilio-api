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

extension TwilioLookupsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            func get(phoneNumber: String, _ query: TwilioLookupsContracts.API.V1.PhoneNumbers.Request.GetQuery) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.PhoneNumber
        }
    }
}

extension TwilioLookupsContracts.API.V1.PhoneNumbers: HTTP.Interface {}

extension TwilioLookupsContracts.API.V1.PhoneNumbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/PhoneNumbers"
        \.phoneNumber
        HTTP.Query.form(TwilioLookupsContracts.API.V1.PhoneNumbers.Request.GetQuery.self)
    }
}

extension TwilioLookupsContracts.API.V1.PhoneNumbers {
    public enum Request {}
}

extension TwilioLookupsContracts.API.V1.PhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("CountryCode")
        public var countryCode: String?
        @Named("Type")
        public var type: [String]?
        @Named("AddOns")
        public var addOns: [String]?
        @Named("AddOnsData")
        public var addOnsData: [String: String]?

        public init(countryCode: String? = nil, type: [String]? = nil, addOns: [String]? = nil, addOnsData: [String: String]? = nil) {
            self.countryCode = countryCode
            self.type = type
            self.addOns = addOns
            self.addOnsData = addOnsData
        }
    }
}
