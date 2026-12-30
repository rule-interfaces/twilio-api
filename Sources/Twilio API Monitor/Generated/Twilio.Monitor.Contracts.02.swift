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
public import Twilio_API_Monitor_Types

extension TwilioMonitorContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V1Event
            func list(_ query: TwilioMonitorContracts.API.V1.Events.Request.ListQuery) async throws(Twilio.Monitor.Failure) -> TwilioMonitorContracts.API.V1.Events.Reply.List
        }
    }
}

extension TwilioMonitorContracts.API.V1.Events: HTTP.Interface {}

extension TwilioMonitorContracts.API.V1.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Events"
        \.sid
    }
}

extension TwilioMonitorContracts.API.V1.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Events"
        HTTP.Query.form(TwilioMonitorContracts.API.V1.Events.Request.ListQuery.self)
    }
}

extension TwilioMonitorContracts.API.V1.Events {
    public enum Request {}
}

extension TwilioMonitorContracts.API.V1.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ActorSid")
        public var actorSid: String?
        @Named("EventType")
        public var eventType: String?
        @Named("ResourceSid")
        public var resourceSid: String?
        @Named("SourceIpAddress")
        public var sourceIpAddress: String?
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            actorSid: String? = nil,
            eventType: String? = nil,
            resourceSid: String? = nil,
            sourceIpAddress: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.actorSid = actorSid
            self.eventType = eventType
            self.resourceSid = resourceSid
            self.sourceIpAddress = sourceIpAddress
            self.startDate = startDate
            self.endDate = endDate
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioMonitorContracts.API.V1.Events {
    public enum Reply {}
}

extension TwilioMonitorContracts.API.V1.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var events: [Twilio.Monitor.V1Event]?
        public var meta: TwilioMonitorContracts.API.V1.Events.Reply.List.Meta?

        public init(events: [Twilio.Monitor.V1Event]? = nil, meta: TwilioMonitorContracts.API.V1.Events.Reply.List.Meta? = nil) {
            self.events = events
            self.meta = meta
        }
    }
}

extension TwilioMonitorContracts.API.V1.Events.Reply.List {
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
