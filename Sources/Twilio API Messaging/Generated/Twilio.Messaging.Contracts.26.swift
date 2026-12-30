public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.Tollfree {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verifications: Verifications.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1TollfreeVerification
            func update(sid: String, _ request: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1TollfreeVerification
            func delete(sid: String) async throws(Twilio.Messaging.Failure)
            func list(
                _ query: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.ListQuery
            ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Tollfree.Verifications.Reply.List
            func create(_ request: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1TollfreeVerification
        }
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Tollfree/Verifications"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Tollfree/Verifications"
        \.sid
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.self)
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Tollfree/Verifications"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Tollfree/Verifications"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.ListQuery.self)
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Tollfree/Verifications"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.self)
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("BusinessName")
        public var businessName: String?
        @Named("BusinessWebsite")
        public var businessWebsite: String?
        @Named("NotificationEmail")
        public var notificationEmail: String?
        @Named("UseCaseCategories")
        public var useCaseCategories: [TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.UseCaseCategories]?
        @Named("UseCaseSummary")
        public var useCaseSummary: String?
        @Named("ProductionMessageSample")
        public var productionMessageSample: String?
        @Named("OptInImageUrls")
        public var optInImageUrls: [String]?
        @Named("OptInType")
        public var optInType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.OptInType?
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
        @Named("EditReason")
        public var editReason: String?
        @Named("BusinessRegistrationNumber")
        public var businessRegistrationNumber: String?
        @Named("BusinessRegistrationAuthority")
        public var businessRegistrationAuthority: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.BusinessRegistrationAuthority?
        @Named("BusinessRegistrationCountry")
        public var businessRegistrationCountry: String?
        @Named("BusinessType")
        public var businessType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.BusinessType?
        @Named("BusinessRegistrationPhoneNumber")
        public var businessRegistrationPhoneNumber: String?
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
        @Named("OptInKeywords")
        public var optInKeywords: [String]?
        @Named("VettingProvider")
        public var vettingProvider: String?
        @Named("VettingId")
        public var vettingId: String?

        @inline(never)
        public init(
            businessName: String? = nil,
            businessWebsite: String? = nil,
            notificationEmail: String? = nil,
            useCaseCategories: [TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.UseCaseCategories]? = nil,
            useCaseSummary: String? = nil,
            productionMessageSample: String? = nil,
            optInImageUrls: [String]? = nil,
            optInType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.OptInType? = nil,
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
            editReason: String? = nil,
            businessRegistrationNumber: String? = nil,
            businessRegistrationAuthority: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.BusinessRegistrationAuthority? = nil,
            businessRegistrationCountry: String? = nil,
            businessType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.BusinessType? = nil,
            businessRegistrationPhoneNumber: String? = nil,
            doingBusinessAs: String? = nil,
            optInConfirmationMessage: String? = nil,
            helpMessageSample: String? = nil,
            privacyPolicyUrl: String? = nil,
            termsAndConditionsUrl: String? = nil,
            ageGatedContent: Bool? = nil,
            optInKeywords: [String]? = nil,
            vettingProvider: String? = nil,
            vettingId: String? = nil
        ) {
            self.businessName = businessName
            self.businessWebsite = businessWebsite
            self.notificationEmail = notificationEmail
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
            self.editReason = editReason
            self.businessRegistrationNumber = businessRegistrationNumber
            self.businessRegistrationAuthority = businessRegistrationAuthority
            self.businessRegistrationCountry = businessRegistrationCountry
            self.businessType = businessType
            self.businessRegistrationPhoneNumber = businessRegistrationPhoneNumber
            self.doingBusinessAs = doingBusinessAs
            self.optInConfirmationMessage = optInConfirmationMessage
            self.helpMessageSample = helpMessageSample
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsAndConditionsUrl = termsAndConditionsUrl
            self.ageGatedContent = ageGatedContent
            self.optInKeywords = optInKeywords
            self.vettingProvider = vettingProvider
            self.vettingId = vettingId
        }
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("TollfreePhoneNumberSid")
        public var tollfreePhoneNumberSid: String?
        @Named("Status")
        public var status: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.ListQuery.Status?
        @Named("ExternalReferenceId")
        public var externalReferenceId: String?
        @Named("IncludeSubAccounts")
        public var includeSubAccounts: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?
        @Named("TrustProductSid")
        public var trustProductSid: [String]?

        public init(
            tollfreePhoneNumberSid: String? = nil,
            status: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.ListQuery.Status? = nil,
            externalReferenceId: String? = nil,
            includeSubAccounts: Bool? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil,
            trustProductSid: [String]? = nil
        ) {
            self.tollfreePhoneNumberSid = tollfreePhoneNumberSid
            self.status = status
            self.externalReferenceId = externalReferenceId
            self.includeSubAccounts = includeSubAccounts
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
            self.trustProductSid = trustProductSid
        }
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("BusinessName")
        public var businessName: String
        @Named("BusinessWebsite")
        public var businessWebsite: String
        @Named("NotificationEmail")
        public var notificationEmail: String
        @Named("UseCaseSummary")
        public var useCaseSummary: String
        @Named("ProductionMessageSample")
        public var productionMessageSample: String
        @Named("OptInImageUrls")
        public var optInImageUrls: [String]
        @Named("OptInType")
        public var optInType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.OptInType
        @Named("MessageVolume")
        public var messageVolume: String
        @Named("TollfreePhoneNumberSid")
        public var tollfreePhoneNumberSid: String
        @Named("UseCaseCategories")
        public var useCaseCategories: [TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.UseCaseCategories]?
        @Named("CustomerProfileSid")
        public var customerProfileSid: String?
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
        @Named("ExternalReferenceId")
        public var externalReferenceId: String?
        @Named("BusinessRegistrationNumber")
        public var businessRegistrationNumber: String?
        @Named("BusinessRegistrationAuthority")
        public var businessRegistrationAuthority: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.BusinessRegistrationAuthority?
        @Named("BusinessRegistrationCountry")
        public var businessRegistrationCountry: String?
        @Named("BusinessType")
        public var businessType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.BusinessType?
        @Named("BusinessRegistrationPhoneNumber")
        public var businessRegistrationPhoneNumber: String?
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
        @Named("OptInKeywords")
        public var optInKeywords: [String]?
        @Named("VettingProvider")
        public var vettingProvider: String?
        @Named("VettingId")
        public var vettingId: String?

        @inline(never)
        public init(
            businessName: String,
            businessWebsite: String,
            notificationEmail: String,
            useCaseSummary: String,
            productionMessageSample: String,
            optInImageUrls: [String],
            optInType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.OptInType,
            messageVolume: String,
            tollfreePhoneNumberSid: String,
            useCaseCategories: [TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.UseCaseCategories]? = nil,
            customerProfileSid: String? = nil,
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
            externalReferenceId: String? = nil,
            businessRegistrationNumber: String? = nil,
            businessRegistrationAuthority: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.BusinessRegistrationAuthority? = nil,
            businessRegistrationCountry: String? = nil,
            businessType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.BusinessType? = nil,
            businessRegistrationPhoneNumber: String? = nil,
            doingBusinessAs: String? = nil,
            optInConfirmationMessage: String? = nil,
            helpMessageSample: String? = nil,
            privacyPolicyUrl: String? = nil,
            termsAndConditionsUrl: String? = nil,
            ageGatedContent: Bool? = nil,
            optInKeywords: [String]? = nil,
            vettingProvider: String? = nil,
            vettingId: String? = nil
        ) {
            self.businessName = businessName
            self.businessWebsite = businessWebsite
            self.notificationEmail = notificationEmail
            self.useCaseSummary = useCaseSummary
            self.productionMessageSample = productionMessageSample
            self.optInImageUrls = optInImageUrls
            self.optInType = optInType
            self.messageVolume = messageVolume
            self.tollfreePhoneNumberSid = tollfreePhoneNumberSid
            self.useCaseCategories = useCaseCategories
            self.customerProfileSid = customerProfileSid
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
            self.externalReferenceId = externalReferenceId
            self.businessRegistrationNumber = businessRegistrationNumber
            self.businessRegistrationAuthority = businessRegistrationAuthority
            self.businessRegistrationCountry = businessRegistrationCountry
            self.businessType = businessType
            self.businessRegistrationPhoneNumber = businessRegistrationPhoneNumber
            self.doingBusinessAs = doingBusinessAs
            self.optInConfirmationMessage = optInConfirmationMessage
            self.helpMessageSample = helpMessageSample
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsAndConditionsUrl = termsAndConditionsUrl
            self.ageGatedContent = ageGatedContent
            self.optInKeywords = optInKeywords
            self.vettingProvider = vettingProvider
            self.vettingId = vettingId
        }
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var verifications: [Twilio.Messaging.V1TollfreeVerification]?
        public var meta: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Reply.List.Meta?

        public init(verifications: [Twilio.Messaging.V1TollfreeVerification]? = nil, meta: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Reply.List.Meta? = nil) {
            self.verifications = verifications
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.UseCaseCategories {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.OptInType {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.BusinessRegistrationAuthority {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.BusinessType {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update {
    public enum UseCaseCategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case twoFactorAuthentication = "TWO_FACTOR_AUTHENTICATION"
        case accountNotifications = "ACCOUNT_NOTIFICATIONS"
        case customerCare = "CUSTOMER_CARE"
        case charityNonprofit = "CHARITY_NONPROFIT"
        case deliveryNotifications = "DELIVERY_NOTIFICATIONS"
        case fraudAlertMessaging = "FRAUD_ALERT_MESSAGING"
        case events = "EVENTS"
        case higherEducation = "HIGHER_EDUCATION"
        case k12 = "K12"
        case marketing = "MARKETING"
        case pollingAndVotingNonPolitical = "POLLING_AND_VOTING_NON_POLITICAL"
        case politicalElectionCampaigns = "POLITICAL_ELECTION_CAMPAIGNS"
        case publicServiceAnnouncement = "PUBLIC_SERVICE_ANNOUNCEMENT"
        case securityAlert = "SECURITY_ALERT"
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update {
    public enum OptInType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case verbal = "VERBAL"
        case webForm = "WEB_FORM"
        case paperForm = "PAPER_FORM"
        case viaText = "VIA_TEXT"
        case mobileQrCode = "MOBILE_QR_CODE"
        case `import` = "IMPORT"
        case importPleaseReplace = "IMPORT_PLEASE_REPLACE"
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update {
    public enum BusinessRegistrationAuthority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ein = "EIN"
        case cbn = "CBN"
        case crn = "CRN"
        case provincialNumber = "PROVINCIAL_NUMBER"
        case vat = "VAT"
        case acn = "ACN"
        case abn = "ABN"
        case brn = "BRN"
        case siren = "SIREN"
        case siret = "SIRET"
        case nzbn = "NZBN"
        case ustIdNr = "USt-IdNr"
        case cif = "CIF"
        case nif = "NIF"
        case cnpj = "CNPJ"
        case uid = "UID"
        case neq = "NEQ"
        case other = "OTHER"
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update {
    public enum BusinessType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case privateProfit = "PRIVATE_PROFIT"
        case publicProfit = "PUBLIC_PROFIT"
        case soleProprietor = "SOLE_PROPRIETOR"
        case nonProfit = "NON_PROFIT"
        case government = "GOVERNMENT"
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pendingReview = "PENDING_REVIEW"
        case inReview = "IN_REVIEW"
        case twilioApproved = "TWILIO_APPROVED"
        case twilioRejected = "TWILIO_REJECTED"
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.UseCaseCategories {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.OptInType {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.BusinessRegistrationAuthority {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.BusinessType {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create {
    public enum UseCaseCategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case twoFactorAuthentication = "TWO_FACTOR_AUTHENTICATION"
        case accountNotifications = "ACCOUNT_NOTIFICATIONS"
        case customerCare = "CUSTOMER_CARE"
        case charityNonprofit = "CHARITY_NONPROFIT"
        case deliveryNotifications = "DELIVERY_NOTIFICATIONS"
        case fraudAlertMessaging = "FRAUD_ALERT_MESSAGING"
        case events = "EVENTS"
        case higherEducation = "HIGHER_EDUCATION"
        case k12 = "K12"
        case marketing = "MARKETING"
        case pollingAndVotingNonPolitical = "POLLING_AND_VOTING_NON_POLITICAL"
        case politicalElectionCampaigns = "POLITICAL_ELECTION_CAMPAIGNS"
        case publicServiceAnnouncement = "PUBLIC_SERVICE_ANNOUNCEMENT"
        case securityAlert = "SECURITY_ALERT"
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create {
    public enum OptInType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case verbal = "VERBAL"
        case webForm = "WEB_FORM"
        case paperForm = "PAPER_FORM"
        case viaText = "VIA_TEXT"
        case mobileQrCode = "MOBILE_QR_CODE"
        case `import` = "IMPORT"
        case importPleaseReplace = "IMPORT_PLEASE_REPLACE"
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create {
    public enum BusinessRegistrationAuthority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ein = "EIN"
        case cbn = "CBN"
        case crn = "CRN"
        case provincialNumber = "PROVINCIAL_NUMBER"
        case vat = "VAT"
        case acn = "ACN"
        case abn = "ABN"
        case brn = "BRN"
        case siren = "SIREN"
        case siret = "SIRET"
        case nzbn = "NZBN"
        case ustIdNr = "USt-IdNr"
        case cif = "CIF"
        case nif = "NIF"
        case cnpj = "CNPJ"
        case uid = "UID"
        case neq = "NEQ"
        case other = "OTHER"
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create {
    public enum BusinessType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case privateProfit = "PRIVATE_PROFIT"
        case publicProfit = "PUBLIC_PROFIT"
        case soleProprietor = "SOLE_PROPRIETOR"
        case nonProfit = "NON_PROFIT"
        case government = "GOVERNMENT"
    }
}
