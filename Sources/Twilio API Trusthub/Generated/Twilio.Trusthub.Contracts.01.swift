public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct A2PBrandRegistrations: A2PBrandRegistrations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request.Create) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.A2pEmbeddedSession
            func createEmbeddedSession(id: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.A2pEmbeddedSession
        }
    }
}

extension TwilioTrusthubContracts.API.V1.A2PBrandRegistrations: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/A2PBrandRegistrations"
        HTTP.Body.json(TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.CreateEmbeddedSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/A2PBrandRegistrations"
        \.id
        "EmbeddedSessions"
    }
}

extension TwilioTrusthubContracts.API.V1.A2PBrandRegistrations {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("brandType")
        public var brandType: TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request.Create.BrandType
        @Named("notificationEmail")
        public var notificationEmail: Coder::Coder.Text<Email::Email.Address>
        @Named("themeSetId")
        public var themeSetId: String?
        @Named("friendlyName")
        public var friendlyName: String?
        @Named("businessName")
        public var businessName: String?
        @Named("businessRegistrationAuthority")
        public var businessRegistrationAuthority: String?
        @Named("businessRegistrationNumber")
        public var businessRegistrationNumber: String?
        @Named("businessIndustry")
        public var businessIndustry: String?
        @Named("businessWebsite")
        public var businessWebsite: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("businessType")
        public var businessType: String?
        @Named("businessStockSymbol")
        public var businessStockSymbol: String?
        @Named("businessStockExchange")
        public var businessStockExchange: String?
        @Named("businessTaxExemptStatus")
        public var businessTaxExemptStatus: String?
        @Named("brandExternalVettingToken")
        public var brandExternalVettingToken: String?
        @Named("businessStreetAddress")
        public var businessStreetAddress: String?
        @Named("businessStreetAddress2")
        public var businessStreetAddress2: String?
        @Named("businessCity")
        public var businessCity: String?
        @Named("businessStateProvinceRegion")
        public var businessStateProvinceRegion: String?
        @Named("businessPostalCode")
        public var businessPostalCode: String?
        @Named("businessCountry")
        public var businessCountry: String?
        @Named("businessContactFirstName")
        public var businessContactFirstName: String?
        @Named("businessContactLastName")
        public var businessContactLastName: String?
        @Named("businessContactEmail")
        public var businessContactEmail: Coder::Coder.Text<Email::Email.Address>?
        @Named("businessContactPhone")
        public var businessContactPhone: String?
        @Named("authorizedContactVerificationEmail")
        public var authorizedContactVerificationEmail: Coder::Coder.Text<Email::Email.Address>?
        @Named("authorizedContactMobilePhoneNumberE164")
        public var authorizedContactMobilePhoneNumberE164: String?
        @Named("isTest")
        public var isTest: Bool?
        @Named("skipAutomaticSecVet")
        public var skipAutomaticSecVet: Bool?

        public init(
            brandType: TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request.Create.BrandType,
            notificationEmail: Coder::Coder.Text<Email::Email.Address>,
            themeSetId: String? = nil,
            friendlyName: String? = nil,
            businessName: String? = nil,
            businessRegistrationAuthority: String? = nil,
            businessRegistrationNumber: String? = nil,
            businessIndustry: String? = nil,
            businessWebsite: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            businessType: String? = nil,
            businessStockSymbol: String? = nil,
            businessStockExchange: String? = nil,
            businessTaxExemptStatus: String? = nil,
            brandExternalVettingToken: String? = nil,
            businessStreetAddress: String? = nil,
            businessStreetAddress2: String? = nil,
            businessCity: String? = nil,
            businessStateProvinceRegion: String? = nil,
            businessPostalCode: String? = nil,
            businessCountry: String? = nil,
            businessContactFirstName: String? = nil,
            businessContactLastName: String? = nil,
            businessContactEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            businessContactPhone: String? = nil,
            authorizedContactVerificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            authorizedContactMobilePhoneNumberE164: String? = nil,
            isTest: Bool? = nil,
            skipAutomaticSecVet: Bool? = nil
        ) {
            self.brandType = brandType
            self.notificationEmail = notificationEmail
            self.themeSetId = themeSetId
            self.friendlyName = friendlyName
            self.businessName = businessName
            self.businessRegistrationAuthority = businessRegistrationAuthority
            self.businessRegistrationNumber = businessRegistrationNumber
            self.businessIndustry = businessIndustry
            self.businessWebsite = businessWebsite
            self.businessType = businessType
            self.businessStockSymbol = businessStockSymbol
            self.businessStockExchange = businessStockExchange
            self.businessTaxExemptStatus = businessTaxExemptStatus
            self.brandExternalVettingToken = brandExternalVettingToken
            self.businessStreetAddress = businessStreetAddress
            self.businessStreetAddress2 = businessStreetAddress2
            self.businessCity = businessCity
            self.businessStateProvinceRegion = businessStateProvinceRegion
            self.businessPostalCode = businessPostalCode
            self.businessCountry = businessCountry
            self.businessContactFirstName = businessContactFirstName
            self.businessContactLastName = businessContactLastName
            self.businessContactEmail = businessContactEmail
            self.businessContactPhone = businessContactPhone
            self.authorizedContactVerificationEmail = authorizedContactVerificationEmail
            self.authorizedContactMobilePhoneNumberE164 = authorizedContactMobilePhoneNumberE164
            self.isTest = isTest
            self.skipAutomaticSecVet = skipAutomaticSecVet
        }
    }
}

extension TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request.Create.BrandType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "SOLE_PROPRIETOR": .soleProprietor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .soleProprietor: "SOLE_PROPRIETOR"
        case .other(let value): value
        }
    }
}

extension TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request.Create {
    public enum BrandType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case soleProprietor
        case other(String)
    }
}
