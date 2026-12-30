public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1TollfreeVerification: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var customerProfileSid: String?
        public var trustProductSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var regulatedItemSid: String?
        public var businessName: String?
        public var businessStreetAddress: String?
        public var businessStreetAddress2: String?
        public var businessCity: String?
        public var businessStateProvinceRegion: String?
        public var businessPostalCode: String?
        public var businessCountry: String?
        public var businessWebsite: String?
        public var businessContactFirstName: String?
        public var businessContactLastName: String?
        public var businessContactEmail: String?
        public var businessContactPhone: String?
        public var notificationEmail: String?
        public var useCaseCategories: [Twilio.Messaging.V1TollfreeVerification.UseCaseCategories]?
        public var useCaseSummary: String?
        public var productionMessageSample: String?
        public var optInImageUrls: [String]?
        public var optInType: Twilio.Messaging.V1TollfreeVerification.OptInType?
        public var messageVolume: String?
        public var additionalInformation: String?
        public var tollfreePhoneNumberSid: String?
        public var tollfreePhoneNumber: String?
        public var status: Twilio.Messaging.V1TollfreeVerification.Status?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var rejectionReason: String?
        public var errorCode: Int64?
        public var editExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var editAllowed: Bool?
        public var businessRegistrationNumber: String?
        public var businessRegistrationAuthority: Twilio.Messaging.V1TollfreeVerification.BusinessRegistrationAuthority?
        public var businessRegistrationCountry: String?
        public var businessType: Twilio.Messaging.V1TollfreeVerification.BusinessType?
        public var businessRegistrationPhoneNumber: String?
        public var doingBusinessAs: String?
        public var optInConfirmationMessage: String?
        public var helpMessageSample: String?
        public var privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var ageGatedContent: Bool?
        public var optInKeywords: [String]?
        public var rejectionReasons: [JSON]?
        public var resourceLinks: JSON?
        public var externalReferenceId: String?
        public var vettingId: String?
        public var vettingProvider: String?
        public var vettingIdExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            customerProfileSid: String? = nil,
            trustProductSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            regulatedItemSid: String? = nil,
            businessName: String? = nil,
            businessStreetAddress: String? = nil,
            businessStreetAddress2: String? = nil,
            businessCity: String? = nil,
            businessStateProvinceRegion: String? = nil,
            businessPostalCode: String? = nil,
            businessCountry: String? = nil,
            businessWebsite: String? = nil,
            businessContactFirstName: String? = nil,
            businessContactLastName: String? = nil,
            businessContactEmail: String? = nil,
            businessContactPhone: String? = nil,
            notificationEmail: String? = nil,
            useCaseCategories: [Twilio.Messaging.V1TollfreeVerification.UseCaseCategories]? = nil,
            useCaseSummary: String? = nil,
            productionMessageSample: String? = nil,
            optInImageUrls: [String]? = nil,
            optInType: Twilio.Messaging.V1TollfreeVerification.OptInType? = nil,
            messageVolume: String? = nil,
            additionalInformation: String? = nil,
            tollfreePhoneNumberSid: String? = nil,
            tollfreePhoneNumber: String? = nil,
            status: Twilio.Messaging.V1TollfreeVerification.Status? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            rejectionReason: String? = nil,
            errorCode: Int64? = nil,
            editExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            editAllowed: Bool? = nil,
            businessRegistrationNumber: String? = nil,
            businessRegistrationAuthority: Twilio.Messaging.V1TollfreeVerification.BusinessRegistrationAuthority? = nil,
            businessRegistrationCountry: String? = nil,
            businessType: Twilio.Messaging.V1TollfreeVerification.BusinessType? = nil,
            businessRegistrationPhoneNumber: String? = nil,
            doingBusinessAs: String? = nil,
            optInConfirmationMessage: String? = nil,
            helpMessageSample: String? = nil,
            privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ageGatedContent: Bool? = nil,
            optInKeywords: [String]? = nil,
            rejectionReasons: [JSON]? = nil,
            resourceLinks: JSON? = nil,
            externalReferenceId: String? = nil,
            vettingId: String? = nil,
            vettingProvider: String? = nil,
            vettingIdExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.customerProfileSid = customerProfileSid
            self.trustProductSid = trustProductSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.regulatedItemSid = regulatedItemSid
            self.businessName = businessName
            self.businessStreetAddress = businessStreetAddress
            self.businessStreetAddress2 = businessStreetAddress2
            self.businessCity = businessCity
            self.businessStateProvinceRegion = businessStateProvinceRegion
            self.businessPostalCode = businessPostalCode
            self.businessCountry = businessCountry
            self.businessWebsite = businessWebsite
            self.businessContactFirstName = businessContactFirstName
            self.businessContactLastName = businessContactLastName
            self.businessContactEmail = businessContactEmail
            self.businessContactPhone = businessContactPhone
            self.notificationEmail = notificationEmail
            self.useCaseCategories = useCaseCategories
            self.useCaseSummary = useCaseSummary
            self.productionMessageSample = productionMessageSample
            self.optInImageUrls = optInImageUrls
            self.optInType = optInType
            self.messageVolume = messageVolume
            self.additionalInformation = additionalInformation
            self.tollfreePhoneNumberSid = tollfreePhoneNumberSid
            self.tollfreePhoneNumber = tollfreePhoneNumber
            self.status = status
            self.url = url
            self.rejectionReason = rejectionReason
            self.errorCode = errorCode
            self.editExpiration = editExpiration
            self.editAllowed = editAllowed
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
            self.rejectionReasons = rejectionReasons
            self.resourceLinks = resourceLinks
            self.externalReferenceId = externalReferenceId
            self.vettingId = vettingId
            self.vettingProvider = vettingProvider
            self.vettingIdExpiration = vettingIdExpiration
        }
    }
}

extension Twilio.Messaging.V1TollfreeVerification.UseCaseCategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TWO_FACTOR_AUTHENTICATION": .twoFactorAuthentication
            case "ACCOUNT_NOTIFICATIONS": .accountNotifications
            case "CUSTOMER_CARE": .customerCare
            case "CHARITY_NONPROFIT": .charityNonprofit
            case "DELIVERY_NOTIFICATIONS": .deliveryNotifications
            case "FRAUD_ALERT_MESSAGING": .fraudAlertMessaging
            case "EVENTS": .events
            case "HIGHER_EDUCATION": .higherEducation
            case "K12": .k12
            case "MARKETING": .marketing
            case "POLLING_AND_VOTING_NON_POLITICAL": .pollingAndVotingNonPolitical
            case "POLITICAL_ELECTION_CAMPAIGNS": .politicalElectionCampaigns
            case "PUBLIC_SERVICE_ANNOUNCEMENT": .publicServiceAnnouncement
            case "SECURITY_ALERT": .securityAlert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twoFactorAuthentication: "TWO_FACTOR_AUTHENTICATION"
        case .accountNotifications: "ACCOUNT_NOTIFICATIONS"
        case .customerCare: "CUSTOMER_CARE"
        case .charityNonprofit: "CHARITY_NONPROFIT"
        case .deliveryNotifications: "DELIVERY_NOTIFICATIONS"
        case .fraudAlertMessaging: "FRAUD_ALERT_MESSAGING"
        case .events: "EVENTS"
        case .higherEducation: "HIGHER_EDUCATION"
        case .k12: "K12"
        case .marketing: "MARKETING"
        case .pollingAndVotingNonPolitical: "POLLING_AND_VOTING_NON_POLITICAL"
        case .politicalElectionCampaigns: "POLITICAL_ELECTION_CAMPAIGNS"
        case .publicServiceAnnouncement: "PUBLIC_SERVICE_ANNOUNCEMENT"
        case .securityAlert: "SECURITY_ALERT"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1TollfreeVerification.OptInType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERBAL": .verbal
            case "WEB_FORM": .webForm
            case "PAPER_FORM": .paperForm
            case "VIA_TEXT": .viaText
            case "MOBILE_QR_CODE": .mobileQrCode
            case "IMPORT": .`import`
            case "IMPORT_PLEASE_REPLACE": .importPleaseReplace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verbal: "VERBAL"
        case .webForm: "WEB_FORM"
        case .paperForm: "PAPER_FORM"
        case .viaText: "VIA_TEXT"
        case .mobileQrCode: "MOBILE_QR_CODE"
        case .`import`: "IMPORT"
        case .importPleaseReplace: "IMPORT_PLEASE_REPLACE"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1TollfreeVerification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_REVIEW": .pendingReview
            case "IN_REVIEW": .inReview
            case "TWILIO_APPROVED": .twilioApproved
            case "TWILIO_REJECTED": .twilioRejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingReview: "PENDING_REVIEW"
        case .inReview: "IN_REVIEW"
        case .twilioApproved: "TWILIO_APPROVED"
        case .twilioRejected: "TWILIO_REJECTED"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1TollfreeVerification.BusinessRegistrationAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EIN": .ein
            case "CBN": .cbn
            case "CRN": .crn
            case "PROVINCIAL_NUMBER": .provincialNumber
            case "VAT": .vat
            case "ACN": .acn
            case "ABN": .abn
            case "BRN": .brn
            case "SIREN": .siren
            case "SIRET": .siret
            case "NZBN": .nzbn
            case "USt-IdNr": .ustIdNr
            case "CIF": .cif
            case "NIF": .nif
            case "CNPJ": .cnpj
            case "UID": .uid
            case "NEQ": .neq
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ein: "EIN"
        case .cbn: "CBN"
        case .crn: "CRN"
        case .provincialNumber: "PROVINCIAL_NUMBER"
        case .vat: "VAT"
        case .acn: "ACN"
        case .abn: "ABN"
        case .brn: "BRN"
        case .siren: "SIREN"
        case .siret: "SIRET"
        case .nzbn: "NZBN"
        case .ustIdNr: "USt-IdNr"
        case .cif: "CIF"
        case .nif: "NIF"
        case .cnpj: "CNPJ"
        case .uid: "UID"
        case .neq: "NEQ"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Twilio.Messaging.V1TollfreeVerification.BusinessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRIVATE_PROFIT": .privateProfit
            case "PUBLIC_PROFIT": .publicProfit
            case "SOLE_PROPRIETOR": .soleProprietor
            case "NON_PROFIT": .nonProfit
            case "GOVERNMENT": .government
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .privateProfit: "PRIVATE_PROFIT"
        case .publicProfit: "PUBLIC_PROFIT"
        case .soleProprietor: "SOLE_PROPRIETOR"
        case .nonProfit: "NON_PROFIT"
        case .government: "GOVERNMENT"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1TollfreeVerification {
    public enum UseCaseCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twoFactorAuthentication
        case accountNotifications
        case customerCare
        case charityNonprofit
        case deliveryNotifications
        case fraudAlertMessaging
        case events
        case higherEducation
        case k12
        case marketing
        case pollingAndVotingNonPolitical
        case politicalElectionCampaigns
        case publicServiceAnnouncement
        case securityAlert
        case other(String)
    }
}

extension Twilio.Messaging.V1TollfreeVerification {
    public enum OptInType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verbal
        case webForm
        case paperForm
        case viaText
        case mobileQrCode
        case `import`
        case importPleaseReplace
        case other(String)
    }
}

extension Twilio.Messaging.V1TollfreeVerification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingReview
        case inReview
        case twilioApproved
        case twilioRejected
        case other(String)
    }
}

extension Twilio.Messaging.V1TollfreeVerification {
    public enum BusinessRegistrationAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ein
        case cbn
        case crn
        case provincialNumber
        case vat
        case acn
        case abn
        case brn
        case siren
        case siret
        case nzbn
        case ustIdNr
        case cif
        case nif
        case cnpj
        case uid
        case neq
        case other
        case otherValue(String)
    }
}

extension Twilio.Messaging.V1TollfreeVerification {
    public enum BusinessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case privateProfit
        case publicProfit
        case soleProprietor
        case nonProfit
        case government
        case other(String)
    }
}
