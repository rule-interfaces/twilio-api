public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateShortCodeApplicationResponse: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var applicationRequirementsSid: String?
        public var applicationRequirementsVersion: Int64?
        public var accountSid: String?
        public var bundleSid: String?
        public var reviewer: String?
        public var zendeskTicketId: String?
        public var friendlyName: String?
        public var notificationEmails: [String]?
        public var isoCountry: String?
        public var state: Twilio.Numbers.CreateShortCodeApplicationResponse.State?
        public var setup: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup?
        public var businessInformation: Twilio.Numbers.CreateShortCodeApplicationResponse.BusinessInformation?
        public var userSignUp: Twilio.Numbers.CreateShortCodeApplicationResponse.UserSignUp?
        public var complianceKeywords: Twilio.Numbers.CreateShortCodeApplicationResponse.ComplianceKeywords?
        public var contentExamples: Twilio.Numbers.CreateShortCodeApplicationResponse.ContentExamples?
        public var smsCampaignDetails: Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var updatedBy: String?

        @inline(never)
        public init(
            sid: String? = nil,
            applicationRequirementsSid: String? = nil,
            applicationRequirementsVersion: Int64? = nil,
            accountSid: String? = nil,
            bundleSid: String? = nil,
            reviewer: String? = nil,
            zendeskTicketId: String? = nil,
            friendlyName: String? = nil,
            notificationEmails: [String]? = nil,
            isoCountry: String? = nil,
            state: Twilio.Numbers.CreateShortCodeApplicationResponse.State? = nil,
            setup: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup? = nil,
            businessInformation: Twilio.Numbers.CreateShortCodeApplicationResponse.BusinessInformation? = nil,
            userSignUp: Twilio.Numbers.CreateShortCodeApplicationResponse.UserSignUp? = nil,
            complianceKeywords: Twilio.Numbers.CreateShortCodeApplicationResponse.ComplianceKeywords? = nil,
            contentExamples: Twilio.Numbers.CreateShortCodeApplicationResponse.ContentExamples? = nil,
            smsCampaignDetails: Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            updatedBy: String? = nil
        ) {
            self.sid = sid
            self.applicationRequirementsSid = applicationRequirementsSid
            self.applicationRequirementsVersion = applicationRequirementsVersion
            self.accountSid = accountSid
            self.bundleSid = bundleSid
            self.reviewer = reviewer
            self.zendeskTicketId = zendeskTicketId
            self.friendlyName = friendlyName
            self.notificationEmails = notificationEmails
            self.isoCountry = isoCountry
            self.state = state
            self.setup = setup
            self.businessInformation = businessInformation
            self.userSignUp = userSignUp
            self.complianceKeywords = complianceKeywords
            self.contentExamples = contentExamples
            self.smsCampaignDetails = smsCampaignDetails
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.createdBy = createdBy
            self.updatedBy = updatedBy
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "TWILIO_REVIEW": .twilioReview
            case "PENDING_PAYMENT": .pendingPayment
            case "PAYMENT_FAILED": .paymentFailed
            case "IN_PROVISIONING": .inProvisioning
            case "PENDING_CARRIER": .pendingCarrier
            case "APPROVED": .approved
            case "CORRECTIONS_NEEDED": .correctionsNeeded
            case "CANCELED": .canceled
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .twilioReview: "TWILIO_REVIEW"
        case .pendingPayment: "PENDING_PAYMENT"
        case .paymentFailed: "PAYMENT_FAILED"
        case .inProvisioning: "IN_PROVISIONING"
        case .pendingCarrier: "PENDING_CARRIER"
        case .approved: "APPROVED"
        case .correctionsNeeded: "CORRECTIONS_NEEDED"
        case .canceled: "CANCELED"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.RequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEW": .new
            case "MIGRATION": .migration
            case "LEASE": .lease
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "NEW"
        case .migration: "MIGRATION"
        case .lease: "LEASE"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.TrafficType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRANSACTIONAL": .transactional
            case "PROMOTIONAL": .promotional
            case "BOTH": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transactional: "TRANSACTIONAL"
        case .promotional: "PROMOTIONAL"
        case .both: "BOTH"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.LeaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RANDOM": .random
            case "VANITY": .vanity
            case "SELF_LEASED": .selfLeased
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .random: "RANDOM"
        case .vanity: "VANITY"
        case .selfLeased: "SELF_LEASED"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.PaymentFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUARTERLY": .quarterly
            case "YEARLY": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .quarterly: "QUARTERLY"
        case .yearly: "YEARLY"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.Setup {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case migration
        case lease
        case other(String)
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.Setup {
    public enum TrafficType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transactional
        case promotional
        case both
        case other(String)
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.Setup {
    public enum LeaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case vanity
        case selfLeased
        case other(String)
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.Setup {
    public enum PaymentFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quarterly
        case yearly
        case other(String)
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.UserSignUp.SignUpOptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONLINE_WEB_FORM": .onlineWebForm
            case "IVR": .ivr
            case "VERBALLY": .verbally
            case "MOBILE_APP_OR_DIGITAL_KIOSK": .mobileAppOrDigitalKiosk
            case "PAPER_FORM": .paperForm
            case "SHORTCODE_KEYWORD": .shortcodeKeyword
            case "OTHER_FORM": .otherForm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onlineWebForm: "ONLINE_WEB_FORM"
        case .ivr: "IVR"
        case .verbally: "VERBALLY"
        case .mobileAppOrDigitalKiosk: "MOBILE_APP_OR_DIGITAL_KIOSK"
        case .paperForm: "PAPER_FORM"
        case .shortcodeKeyword: "SHORTCODE_KEYWORD"
        case .otherForm: "OTHER_FORM"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.UserSignUp {
    public enum SignUpOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onlineWebForm
        case ivr
        case verbally
        case mobileAppOrDigitalKiosk
        case paperForm
        case shortcodeKeyword
        case otherForm
        case other(String)
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.CustomerCareChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOLL_FREE_NUMBER": .tollFreeNumber
            case "EMAIL": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tollFreeNumber: "TOLL_FREE_NUMBER"
        case .email: "EMAIL"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.CampaignFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_MESSAGE_PER_SIGNUP": .oneMessagePerSignup
            case "LIMITED_NUMBER_OF_MESSAGES_PER_SIGNUP": .limitedNumberOfMessagesPerSignup
            case "LIMITED_NUMBER_OF_MESSAGES_AT_RECURRING_INTERVALS": .limitedNumberOfMessagesAtRecurringIntervals
            case "VARIABLE_NUMBER_OF_MESSAGES_AT_UNPREDICTABLE_INTERVALS": .variableNumberOfMessagesAtUnpredictableIntervals
            case "LIMITED_NUMBER_OF_MESSAGES_IN_RESPONSE_TO_KEYWORDS": .limitedNumberOfMessagesInResponseToKeywords
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneMessagePerSignup: "ONE_MESSAGE_PER_SIGNUP"
        case .limitedNumberOfMessagesPerSignup: "LIMITED_NUMBER_OF_MESSAGES_PER_SIGNUP"
        case .limitedNumberOfMessagesAtRecurringIntervals: "LIMITED_NUMBER_OF_MESSAGES_AT_RECURRING_INTERVALS"
        case .variableNumberOfMessagesAtUnpredictableIntervals: "VARIABLE_NUMBER_OF_MESSAGES_AT_UNPREDICTABLE_INTERVALS"
        case .limitedNumberOfMessagesInResponseToKeywords: "LIMITED_NUMBER_OF_MESSAGES_IN_RESPONSE_TO_KEYWORDS"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.ScUseCaseCategories {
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

extension Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails {
    public enum CustomerCareChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tollFreeNumber
        case email
        case other(String)
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails {
    public enum CampaignFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneMessagePerSignup
        case limitedNumberOfMessagesPerSignup
        case limitedNumberOfMessagesAtRecurringIntervals
        case variableNumberOfMessagesAtUnpredictableIntervals
        case limitedNumberOfMessagesInResponseToKeywords
        case other(String)
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails {
    public enum ScUseCaseCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Twilio.Numbers.CreateShortCodeApplicationResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case twilioReview
        case pendingPayment
        case paymentFailed
        case inProvisioning
        case pendingCarrier
        case approved
        case correctionsNeeded
        case canceled
        case archived
        case other(String)
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Setup: Hashable, Sendable, JSON.Coded {
        public var requestType: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.RequestType?
        public var trafficType: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.TrafficType?
        public var leaseType: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.LeaseType?
        public var paymentFrequency: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.PaymentFrequency?
        public var shortCodePreference: String?
        public var mmsEnabled: Bool?
        public var freeToEndUser: Bool?
        public var chargesApply: Bool?
        public var currentProvider: String?
        public var migratedMmsEnabled: Bool?
        public var migratedLiveTraffic: Bool?

        public init(
            requestType: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.RequestType? = nil,
            trafficType: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.TrafficType? = nil,
            leaseType: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.LeaseType? = nil,
            paymentFrequency: Twilio.Numbers.CreateShortCodeApplicationResponse.Setup.PaymentFrequency? = nil,
            shortCodePreference: String? = nil,
            mmsEnabled: Bool? = nil,
            freeToEndUser: Bool? = nil,
            chargesApply: Bool? = nil,
            currentProvider: String? = nil,
            migratedMmsEnabled: Bool? = nil,
            migratedLiveTraffic: Bool? = nil
        ) {
            self.requestType = requestType
            self.trafficType = trafficType
            self.leaseType = leaseType
            self.paymentFrequency = paymentFrequency
            self.shortCodePreference = shortCodePreference
            self.mmsEnabled = mmsEnabled
            self.freeToEndUser = freeToEndUser
            self.chargesApply = chargesApply
            self.currentProvider = currentProvider
            self.migratedMmsEnabled = migratedMmsEnabled
            self.migratedLiveTraffic = migratedLiveTraffic
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessInformation: Hashable, Sendable, JSON.Coded {
        public var managingCompanyProfile: String?
        public var customerFacingProfile: String?
        public var businessWebsite: String?
        public var einManagingCompanyProfile: String?
        public var einCustomerFacingProfile: String?

        public init(
            managingCompanyProfile: String? = nil,
            customerFacingProfile: String? = nil,
            businessWebsite: String? = nil,
            einManagingCompanyProfile: String? = nil,
            einCustomerFacingProfile: String? = nil
        ) {
            self.managingCompanyProfile = managingCompanyProfile
            self.customerFacingProfile = customerFacingProfile
            self.businessWebsite = businessWebsite
            self.einManagingCompanyProfile = einManagingCompanyProfile
            self.einCustomerFacingProfile = einCustomerFacingProfile
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSignUp: Hashable, Sendable, JSON.Coded {
        public var signUpOptions: [Twilio.Numbers.CreateShortCodeApplicationResponse.UserSignUp.SignUpOptions]?
        public var doubleOptInProcess: Bool?
        public var doubleOptInMessage: String?
        public var signUpConfirmationMessage: String?
        public var doubleOptInResponseMessage: String?
        public var onlineWebFormMessage: String?
        public var keywordMessage: String?
        public var ivrMessage: String?
        public var otherFormMessage: String?

        public init(
            signUpOptions: [Twilio.Numbers.CreateShortCodeApplicationResponse.UserSignUp.SignUpOptions]? = nil,
            doubleOptInProcess: Bool? = nil,
            doubleOptInMessage: String? = nil,
            signUpConfirmationMessage: String? = nil,
            doubleOptInResponseMessage: String? = nil,
            onlineWebFormMessage: String? = nil,
            keywordMessage: String? = nil,
            ivrMessage: String? = nil,
            otherFormMessage: String? = nil
        ) {
            self.signUpOptions = signUpOptions
            self.doubleOptInProcess = doubleOptInProcess
            self.doubleOptInMessage = doubleOptInMessage
            self.signUpConfirmationMessage = signUpConfirmationMessage
            self.doubleOptInResponseMessage = doubleOptInResponseMessage
            self.onlineWebFormMessage = onlineWebFormMessage
            self.keywordMessage = keywordMessage
            self.ivrMessage = ivrMessage
            self.otherFormMessage = otherFormMessage
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceKeywords: Hashable, Sendable, JSON.Coded {
        public var help: String?
        public var stop: String?
        public var info: String?
        public var aide: String?
        public var arret: String?
        public var optOutFiltering: Bool?

        public init(help: String? = nil, stop: String? = nil, info: String? = nil, aide: String? = nil, arret: String? = nil, optOutFiltering: Bool? = nil) {
            self.help = help
            self.stop = stop
            self.info = info
            self.aide = aide
            self.arret = arret
            self.optOutFiltering = optOutFiltering
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentExamples: Hashable, Sendable, JSON.Coded {
        public var examples: [String]?

        public init(examples: [String]? = nil) {
            self.examples = examples
        }
    }
}

extension Twilio.Numbers.CreateShortCodeApplicationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsCampaignDetails: Hashable, Sendable, JSON.Coded {
        public var campaignName: String?
        public var campaignBrandWebsite: String?
        public var customerCareChannel: Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.CustomerCareChannel?
        public var customerCareValue: String?
        public var campaignFrequency: [Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.CampaignFrequency]?
        public var scUseCaseCategories: [Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.ScUseCaseCategories]?
        public var smsTermsOfServiceUrl: String?
        public var smsPrivacyPolicyUrl: String?
        public var monthlyOutboundVolumeExpected: String?
        public var monthlyInboundVolumeExpected: String?
        public var avgMonthlyMessagesSentToEachSubscriber: String?
        public var avgMonthlyMessagesReceivedFromSubscribers: String?
        public var estimatedTotalSubscribers: String?
        public var durationOfTheCampaign: String?
        public var plannedTrafficSpikes: String?
        public var spikeDetails: String?
        public var expectedTrafficStartDate: String?

        public init(
            campaignName: String? = nil,
            campaignBrandWebsite: String? = nil,
            customerCareChannel: Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.CustomerCareChannel? = nil,
            customerCareValue: String? = nil,
            campaignFrequency: [Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.CampaignFrequency]? = nil,
            scUseCaseCategories: [Twilio.Numbers.CreateShortCodeApplicationResponse.SmsCampaignDetails.ScUseCaseCategories]? = nil,
            smsTermsOfServiceUrl: String? = nil,
            smsPrivacyPolicyUrl: String? = nil,
            monthlyOutboundVolumeExpected: String? = nil,
            monthlyInboundVolumeExpected: String? = nil,
            avgMonthlyMessagesSentToEachSubscriber: String? = nil,
            avgMonthlyMessagesReceivedFromSubscribers: String? = nil,
            estimatedTotalSubscribers: String? = nil,
            durationOfTheCampaign: String? = nil,
            plannedTrafficSpikes: String? = nil,
            spikeDetails: String? = nil,
            expectedTrafficStartDate: String? = nil
        ) {
            self.campaignName = campaignName
            self.campaignBrandWebsite = campaignBrandWebsite
            self.customerCareChannel = customerCareChannel
            self.customerCareValue = customerCareValue
            self.campaignFrequency = campaignFrequency
            self.scUseCaseCategories = scUseCaseCategories
            self.smsTermsOfServiceUrl = smsTermsOfServiceUrl
            self.smsPrivacyPolicyUrl = smsPrivacyPolicyUrl
            self.monthlyOutboundVolumeExpected = monthlyOutboundVolumeExpected
            self.monthlyInboundVolumeExpected = monthlyInboundVolumeExpected
            self.avgMonthlyMessagesSentToEachSubscriber = avgMonthlyMessagesSentToEachSubscriber
            self.avgMonthlyMessagesReceivedFromSubscribers = avgMonthlyMessagesReceivedFromSubscribers
            self.estimatedTotalSubscribers = estimatedTotalSubscribers
            self.durationOfTheCampaign = durationOfTheCampaign
            self.plannedTrafficSpikes = plannedTrafficSpikes
            self.spikeDetails = spikeDetails
            self.expectedTrafficStartDate = expectedTrafficStartDate
        }
    }
}
