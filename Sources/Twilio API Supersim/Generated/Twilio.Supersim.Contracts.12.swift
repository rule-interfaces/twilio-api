public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Supersim_Types

extension TwilioSupersimContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageRecords: UsageRecords.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.UsageRecords.Reply.List
        }
    }
}

extension TwilioSupersimContracts.API.V1.UsageRecords: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.UsageRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/UsageRecords"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.UsageRecords {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.UsageRecords.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Sim")
        public var sim: String?
        @Named("Fleet")
        public var fleet: String?
        @Named("Network")
        public var network: String?
        @Named("IsoCountry")
        public var isoCountry: String?
        @Named("Group")
        public var group: TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.Group?
        @Named("Granularity")
        public var granularity: TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.Granularity?
        @Named("StartTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            sim: String? = nil,
            fleet: String? = nil,
            network: String? = nil,
            isoCountry: String? = nil,
            group: TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.Group? = nil,
            granularity: TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.Granularity? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.sim = sim
            self.fleet = fleet
            self.network = network
            self.isoCountry = isoCountry
            self.group = group
            self.granularity = granularity
            self.startTime = startTime
            self.endTime = endTime
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSupersimContracts.API.V1.UsageRecords {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.UsageRecords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var usageRecords: [Twilio.Supersim.UsageRecord]?
        public var meta: TwilioSupersimContracts.API.V1.UsageRecords.Reply.List.Meta?

        public init(usageRecords: [Twilio.Supersim.UsageRecord]? = nil, meta: TwilioSupersimContracts.API.V1.UsageRecords.Reply.List.Meta? = nil) {
            self.usageRecords = usageRecords
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.Group {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery.Granularity {
    public var description: String { rawValue }
}

extension TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery {
    public enum Group: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sim
        case fleet
        case network
        case isoCountry
    }
}

extension TwilioSupersimContracts.API.V1.UsageRecords.Request.ListQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case all
    }
}

extension TwilioSupersimContracts.API.V1.UsageRecords.Reply.List {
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
