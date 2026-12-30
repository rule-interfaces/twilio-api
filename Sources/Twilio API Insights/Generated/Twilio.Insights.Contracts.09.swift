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

extension TwilioInsightsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conferences: Conferences.Interface, Sendable {
        public protocol Interface {
            var participants: TwilioInsightsContracts.API.V1.Conferences.Participants { get }
            func get(conferenceSid: String) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1Conference
            func list(_ query: TwilioInsightsContracts.API.V1.Conferences.Request.ListQuery) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Conferences.Reply.List
        }
    }
}

extension TwilioInsightsContracts.API.V1.Conferences: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Conferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Conferences"
        \.conferenceSid
    }
}

extension TwilioInsightsContracts.API.V1.Conferences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Conferences"
        HTTP.Query.form(TwilioInsightsContracts.API.V1.Conferences.Request.ListQuery.self)
    }
}

extension TwilioInsightsContracts.API.V1.Conferences {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V1.Conferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ConferenceSid")
        public var conferenceSid: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Status")
        public var status: String?
        @Named("CreatedAfter")
        public var createdAfter: String?
        @Named("CreatedBefore")
        public var createdBefore: String?
        @Named("MixerRegion")
        public var mixerRegion: String?
        @Named("Tags")
        public var tags: String?
        @Named("Subaccount")
        public var subaccount: String?
        @Named("DetectedIssues")
        public var detectedIssues: String?
        @Named("EndReason")
        public var endReason: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            conferenceSid: String? = nil,
            friendlyName: String? = nil,
            status: String? = nil,
            createdAfter: String? = nil,
            createdBefore: String? = nil,
            mixerRegion: String? = nil,
            tags: String? = nil,
            subaccount: String? = nil,
            detectedIssues: String? = nil,
            endReason: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.conferenceSid = conferenceSid
            self.friendlyName = friendlyName
            self.status = status
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.mixerRegion = mixerRegion
            self.tags = tags
            self.subaccount = subaccount
            self.detectedIssues = detectedIssues
            self.endReason = endReason
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioInsightsContracts.API.V1.Conferences {
    public enum Reply {}
}

extension TwilioInsightsContracts.API.V1.Conferences.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var conferences: [Twilio.Insights.V1Conference]?
        public var meta: TwilioInsightsContracts.API.V1.Conferences.Reply.List.Meta?

        public init(conferences: [Twilio.Insights.V1Conference]? = nil, meta: TwilioInsightsContracts.API.V1.Conferences.Reply.List.Meta? = nil) {
            self.conferences = conferences
            self.meta = meta
        }
    }
}

extension TwilioInsightsContracts.API.V1.Conferences.Reply.List {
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
