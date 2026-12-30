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
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Initialize: Initialize.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create
            ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceTollfreeInquiry
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ComplianceInquiries/Tollfree/Initialize"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("TollfreePhoneNumber")
        public var tollfreePhoneNumber: String
        @Named("NotificationEmail")
        public var notificationEmail: String
        @Named("CustomerProfileSid")
        public var customerProfileSid: String?
        @Named("BusinessName")
        public var businessName: String?
        @Named("BusinessWebsite")
        public var businessWebsite: String?
        @Named("UseCaseCategories")
        public var useCaseCategories: [String]?
        @Named("UseCaseSummary")
        public var useCaseSummary: String?
        @Named("ProductionMessageSample")
        public var productionMessageSample: String?
        @Named("OptInImageUrls")
        public var optInImageUrls: [String]?
        @Named("OptInType")
        public var optInType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.OptInType?
        @Named("MessageVolume")
        public var messageVolume: String?
        @Named("BusinessStreetAddress")
        public var businessStreetAddress: String?
        @Named("BusinessStreetAddress2")
        public var businessStreetAddress2: String?
        @Named("BusinessCity")
        public var businessCity: String?
        @Named("BusinessStateProvinceRegion")
        public var businessStateProvinceRegion: String?
        @Named("BusinessPostalCode")
        public var businessPostalCode: String?
        @Named("BusinessCountry")
        public var businessCountry: String?
        @Named("AdditionalInformation")
        public var additionalInformation: String?
        @Named("BusinessContactFirstName")
        public var businessContactFirstName: String?
        @Named("BusinessContactLastName")
        public var businessContactLastName: String?
        @Named("BusinessContactEmail")
        public var businessContactEmail: String?
        @Named("BusinessContactPhone")
        public var businessContactPhone: String?
        @Named("ThemeSetId")
        public var themeSetId: String?
        @Named("SkipMessagingUseCase")
        public var skipMessagingUseCase: Bool?
        @Named("BusinessRegistrationNumber")
        public var businessRegistrationNumber: String?
        @Named("BusinessRegistrationAuthority")
        public var businessRegistrationAuthority: String?
        @Named("BusinessRegistrationCountry")
        public var businessRegistrationCountry: String?
        @Named("BusinessType")
        public var businessType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.BusinessType?
        @Named("DoingBusinessAs")
        public var doingBusinessAs: String?
        @Named("OptInConfirmationMessage")
        public var optInConfirmationMessage: String?
        @Named("HelpMessageSample")
        public var helpMessageSample: String?
        @Named("PrivacyPolicyUrl")
        public var privacyPolicyUrl: String?
        @Named("TermsAndConditionsUrl")
        public var termsAndConditionsUrl: String?
        @Named("AgeGatedContent")
        public var ageGatedContent: Bool?
        @Named("ExternalReferenceId")
        public var externalReferenceId: String?
        @Named("OptInKeywords")
        public var optInKeywords: [String]?
        @Named("VettingId")
        public var vettingId: String?
        @Named("VettingProvider")
        public var vettingProvider: String?

        @inline(never)
        public init(
            tollfreePhoneNumber: String,
            notificationEmail: String,
            customerProfileSid: String? = nil,
            businessName: String? = nil,
            businessWebsite: String? = nil,
            useCaseCategories: [String]? = nil,
            useCaseSummary: String? = nil,
            productionMessageSample: String? = nil,
            optInImageUrls: [String]? = nil,
            optInType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.OptInType? = nil,
            messageVolume: String? = nil,
            businessStreetAddress: String? = nil,
            businessStreetAddress2: String? = nil,
            businessCity: String? = nil,
            businessStateProvinceRegion: String? = nil,
            businessPostalCode: String? = nil,
            businessCountry: String? = nil,
            additionalInformation: String? = nil,
            businessContactFirstName: String? = nil,
            businessContactLastName: String? = nil,
            businessContactEmail: String? = nil,
            businessContactPhone: String? = nil,
            themeSetId: String? = nil,
            skipMessagingUseCase: Bool? = nil,
            businessRegistrationNumber: String? = nil,
            businessRegistrationAuthority: String? = nil,
            businessRegistrationCountry: String? = nil,
            businessType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.BusinessType? = nil,
            doingBusinessAs: String? = nil,
            optInConfirmationMessage: String? = nil,
            helpMessageSample: String? = nil,
            privacyPolicyUrl: String? = nil,
            termsAndConditionsUrl: String? = nil,
            ageGatedContent: Bool? = nil,
            externalReferenceId: String? = nil,
            optInKeywords: [String]? = nil,
            vettingId: String? = nil,
            vettingProvider: String? = nil
        ) {
            self.tollfreePhoneNumber = tollfreePhoneNumber
            self.notificationEmail = notificationEmail
            self.customerProfileSid = customerProfileSid
            self.businessName = businessName
            self.businessWebsite = businessWebsite
            self.useCaseCategories = useCaseCategories
            self.useCaseSummary = useCaseSummary
            self.productionMessageSample = productionMessageSample
            self.optInImageUrls = optInImageUrls
            self.optInType = optInType
            self.messageVolume = messageVolume
            self.businessStreetAddress = businessStreetAddress
            self.businessStreetAddress2 = businessStreetAddress2
            self.businessCity = businessCity
            self.businessStateProvinceRegion = businessStateProvinceRegion
            self.businessPostalCode = businessPostalCode
            self.businessCountry = businessCountry
            self.additionalInformation = additionalInformation
            self.businessContactFirstName = businessContactFirstName
            self.businessContactLastName = businessContactLastName
            self.businessContactEmail = businessContactEmail
            self.businessContactPhone = businessContactPhone
            self.themeSetId = themeSetId
            self.skipMessagingUseCase = skipMessagingUseCase
            self.businessRegistrationNumber = businessRegistrationNumber
            self.businessRegistrationAuthority = businessRegistrationAuthority
            self.businessRegistrationCountry = businessRegistrationCountry
            self.businessType = businessType
            self.doingBusinessAs = doingBusinessAs
            self.optInConfirmationMessage = optInConfirmationMessage
            self.helpMessageSample = helpMessageSample
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsAndConditionsUrl = termsAndConditionsUrl
            self.ageGatedContent = ageGatedContent
            self.externalReferenceId = externalReferenceId
            self.optInKeywords = optInKeywords
            self.vettingId = vettingId
            self.vettingProvider = vettingProvider
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.OptInType {
    public var description: String { rawValue }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.BusinessType {
    public var description: String { rawValue }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create {
    public enum OptInType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case verbal = "VERBAL"
        case webForm = "WEB_FORM"
        case paperForm = "PAPER_FORM"
        case viaText = "VIA_TEXT"
        case mobileQrCode = "MOBILE_QR_CODE"
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create {
    public enum BusinessType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case privateProfit = "PRIVATE_PROFIT"
        case publicProfit = "PUBLIC_PROFIT"
        case nonProfit = "NON_PROFIT"
        case soleProprietor = "SOLE_PROPRIETOR"
        case government = "GOVERNMENT"
    }
}
