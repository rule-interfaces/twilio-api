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
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioFlexContracts.API.V1.Insights.Segments.Request.ListQuery) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.Segments.Reply.List
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.Segments: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Insights.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Insights/Segments"
        HTTP.Query.form(TwilioFlexContracts.API.V1.Insights.Segments.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.Segments {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Insights.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("SegmentId")
        public var segmentId: String?
        @Named("ReservationId")
        public var reservationId: [String]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(segmentId: String? = nil, reservationId: [String]? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.segmentId = segmentId
            self.reservationId = reservationId
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.Segments {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.Insights.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var segments: [Twilio.Flex.V1InsightsSegments]?
        public var meta: TwilioFlexContracts.API.V1.Insights.Segments.Reply.List.Meta?

        public init(segments: [Twilio.Flex.V1InsightsSegments]? = nil, meta: TwilioFlexContracts.API.V1.Insights.Segments.Reply.List.Meta? = nil) {
            self.segments = segments
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.Segments.Reply.List {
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
