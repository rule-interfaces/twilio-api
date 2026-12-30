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
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V1.Voice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summaries: Summaries.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Voice.Summaries.Reply.List
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Voice/Summaries"
        HTTP.Query.form(TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.self)
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("From")
        public var from: String?
        @Named("To")
        public var to: String?
        @Named("FromCarrier")
        public var fromCarrier: String?
        @Named("ToCarrier")
        public var toCarrier: String?
        @Named("FromCountryCode")
        public var fromCountryCode: String?
        @Named("ToCountryCode")
        public var toCountryCode: String?
        @Named("VerifiedCaller")
        public var verifiedCaller: Bool?
        @Named("HasTag")
        public var hasTag: Bool?
        @Named("StartTime")
        public var startTime: String?
        @Named("EndTime")
        public var endTime: String?
        @Named("CallType")
        public var callType: String?
        @Named("CallState")
        public var callState: String?
        @Named("Direction")
        public var direction: String?
        @Named("ProcessingState")
        public var processingState: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.ProcessingState?
        @Named("SortBy")
        public var sortBy: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.SortBy?
        @Named("Subaccount")
        public var subaccount: String?
        @Named("AbnormalSession")
        public var abnormalSession: Bool?
        @Named("AnsweredBy")
        public var answeredBy: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.AnsweredBy?
        @Named("AnsweredByAnnotation")
        public var answeredByAnnotation: String?
        @Named("ConnectivityIssueAnnotation")
        public var connectivityIssueAnnotation: String?
        @Named("QualityIssueAnnotation")
        public var qualityIssueAnnotation: String?
        @Named("SpamAnnotation")
        public var spamAnnotation: Bool?
        @Named("CallScoreAnnotation")
        public var callScoreAnnotation: String?
        @Named("BrandedEnabled")
        public var brandedEnabled: Bool?
        @Named("VoiceIntegrityEnabled")
        public var voiceIntegrityEnabled: Bool?
        @Named("BrandedBundleSid")
        public var brandedBundleSid: String?
        @Named("BrandedLogo")
        public var brandedLogo: Bool?
        @Named("BrandedType")
        public var brandedType: String?
        @Named("BrandedUseCase")
        public var brandedUseCase: String?
        @Named("BrandedCallReason")
        public var brandedCallReason: String?
        @Named("VoiceIntegrityBundleSid")
        public var voiceIntegrityBundleSid: String?
        @Named("VoiceIntegrityUseCase")
        public var voiceIntegrityUseCase: String?
        @Named("BusinessProfileIdentity")
        public var businessProfileIdentity: String?
        @Named("BusinessProfileIndustry")
        public var businessProfileIndustry: String?
        @Named("BusinessProfileBundleSid")
        public var businessProfileBundleSid: String?
        @Named("BusinessProfileType")
        public var businessProfileType: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        @inline(never)
        public init(
            from: String? = nil,
            to: String? = nil,
            fromCarrier: String? = nil,
            toCarrier: String? = nil,
            fromCountryCode: String? = nil,
            toCountryCode: String? = nil,
            verifiedCaller: Bool? = nil,
            hasTag: Bool? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            callType: String? = nil,
            callState: String? = nil,
            direction: String? = nil,
            processingState: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.ProcessingState? = nil,
            sortBy: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.SortBy? = nil,
            subaccount: String? = nil,
            abnormalSession: Bool? = nil,
            answeredBy: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.AnsweredBy? = nil,
            answeredByAnnotation: String? = nil,
            connectivityIssueAnnotation: String? = nil,
            qualityIssueAnnotation: String? = nil,
            spamAnnotation: Bool? = nil,
            callScoreAnnotation: String? = nil,
            brandedEnabled: Bool? = nil,
            voiceIntegrityEnabled: Bool? = nil,
            brandedBundleSid: String? = nil,
            brandedLogo: Bool? = nil,
            brandedType: String? = nil,
            brandedUseCase: String? = nil,
            brandedCallReason: String? = nil,
            voiceIntegrityBundleSid: String? = nil,
            voiceIntegrityUseCase: String? = nil,
            businessProfileIdentity: String? = nil,
            businessProfileIndustry: String? = nil,
            businessProfileBundleSid: String? = nil,
            businessProfileType: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.from = from
            self.to = to
            self.fromCarrier = fromCarrier
            self.toCarrier = toCarrier
            self.fromCountryCode = fromCountryCode
            self.toCountryCode = toCountryCode
            self.verifiedCaller = verifiedCaller
            self.hasTag = hasTag
            self.startTime = startTime
            self.endTime = endTime
            self.callType = callType
            self.callState = callState
            self.direction = direction
            self.processingState = processingState
            self.sortBy = sortBy
            self.subaccount = subaccount
            self.abnormalSession = abnormalSession
            self.answeredBy = answeredBy
            self.answeredByAnnotation = answeredByAnnotation
            self.connectivityIssueAnnotation = connectivityIssueAnnotation
            self.qualityIssueAnnotation = qualityIssueAnnotation
            self.spamAnnotation = spamAnnotation
            self.callScoreAnnotation = callScoreAnnotation
            self.brandedEnabled = brandedEnabled
            self.voiceIntegrityEnabled = voiceIntegrityEnabled
            self.brandedBundleSid = brandedBundleSid
            self.brandedLogo = brandedLogo
            self.brandedType = brandedType
            self.brandedUseCase = brandedUseCase
            self.brandedCallReason = brandedCallReason
            self.voiceIntegrityBundleSid = voiceIntegrityBundleSid
            self.voiceIntegrityUseCase = voiceIntegrityUseCase
            self.businessProfileIdentity = businessProfileIdentity
            self.businessProfileIndustry = businessProfileIndustry
            self.businessProfileBundleSid = businessProfileBundleSid
            self.businessProfileType = businessProfileType
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries {
    public enum Reply {}
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var callSummaries: [Twilio.Insights.V1CallSummaries]?
        public var meta: TwilioInsightsContracts.API.V1.Voice.Summaries.Reply.List.Meta?

        public init(callSummaries: [Twilio.Insights.V1CallSummaries]? = nil, meta: TwilioInsightsContracts.API.V1.Voice.Summaries.Reply.List.Meta? = nil) {
            self.callSummaries = callSummaries
            self.meta = meta
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.ProcessingState {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.AnsweredBy {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery {
    public enum ProcessingState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case completed
        case started
        case partial
        case all
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case startTime = "start_time"
        case endTime = "end_time"
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery {
    public enum AnsweredBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknown
        case machineStart = "machine_start"
        case machineEndBeep = "machine_end_beep"
        case machineEndSilence = "machine_end_silence"
        case machineEndOther = "machine_end_other"
        case human
        case fax
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Summaries.Reply.List {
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
