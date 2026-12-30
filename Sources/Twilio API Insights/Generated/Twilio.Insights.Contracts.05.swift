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
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func list(
                callSid: String,
                _ query: TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery
            ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Voice.Metrics.Reply.List
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Voice.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Voice"
        \.callSid
        "Metrics"
        HTTP.Query.form(TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.self)
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Edge")
        public var edge: TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.Edge?
        @Named("Direction")
        public var direction: TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.Direction?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            edge: TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.Edge? = nil,
            direction: TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.Direction? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.edge = edge
            self.direction = direction
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics {
    public enum Reply {}
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var metrics: [Twilio.Insights.V1CallMetric]?
        public var meta: TwilioInsightsContracts.API.V1.Voice.Metrics.Reply.List.Meta?

        public init(metrics: [Twilio.Insights.V1CallMetric]? = nil, meta: TwilioInsightsContracts.API.V1.Voice.Metrics.Reply.List.Meta? = nil) {
            self.metrics = metrics
            self.meta = meta
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.Edge {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery {
    public enum Edge: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknownEdge = "unknown_edge"
        case carrierEdge = "carrier_edge"
        case sipEdge = "sip_edge"
        case sdkEdge = "sdk_edge"
        case clientEdge = "client_edge"
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknown
        case inbound
        case outbound
        case both
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Metrics.Reply.List {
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
