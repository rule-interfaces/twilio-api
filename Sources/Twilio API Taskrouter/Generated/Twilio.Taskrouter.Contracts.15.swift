public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Taskrouter_Types

extension TwilioTaskrouterContracts.API.V1.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workers: Workers.Interface, Sendable {
        public protocol Interface {
            var channels: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels { get }
            var statistics: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics { get }
            var reservations: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations { get }
            var cumulativeStatistics: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.CumulativeStatistics { get }
            var realTimeStatistics: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.RealTimeStatistics { get }
            func list(
                workspaceSid: String,
                _ query: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.ListQuery
            ) async throws(Twilio.Taskrouter.Failure)
                -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.List>
            func create(
                workspaceSid: String,
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.Create
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceWorker>
            func get(
                workspaceSid: String,
                workerSid: String
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceWorker>
            func update(
                workspaceSid: String,
                workerSid: String,
                _ headers: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.UpdateHeaders,
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.Update
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceWorker>
            func delete(
                workspaceSid: String,
                workerSid: String,
                _ headers: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.DeleteHeaders
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers: HTTP.Interface {}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "Workers"
        HTTP.Query.form(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.List.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.List.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Workspaces"
        \.workspaceSid
        "Workers"
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceWorker.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceWorker.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Workspaces/{}/Workers/CumulativeStatistics", "v1/Workspaces/{}/Workers/RealTimeStatistics", "v1/Workspaces/{}/Workers/Statistics")
        "v1/Workspaces"
        \.workspaceSid
        "Workers"
        \.workerSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceWorker.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceWorker.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Workspaces"
        \.workspaceSid
        "Workers"
        \.workerSid
        HTTP.Header.record(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.UpdateHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceWorker.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceWorker.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Workspaces"
        \.workspaceSid
        "Workers"
        \.workerSid
        HTTP.Header.record(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.DeleteHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Twilio.Taskrouter.Failure.refusal)
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers {
    public enum Request {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ActivityName")
        public var activityName: String?
        @Named("ActivitySid")
        public var activitySid: String?
        @Named("Available")
        public var available: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("TargetWorkersExpression")
        public var targetWorkersExpression: String?
        @Named("TaskQueueName")
        public var taskQueueName: String?
        @Named("TaskQueueSid")
        public var taskQueueSid: String?
        @Named("Ordering")
        public var ordering: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            activityName: String? = nil,
            activitySid: String? = nil,
            available: String? = nil,
            friendlyName: String? = nil,
            targetWorkersExpression: String? = nil,
            taskQueueName: String? = nil,
            taskQueueSid: String? = nil,
            ordering: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.activityName = activityName
            self.activitySid = activitySid
            self.available = available
            self.friendlyName = friendlyName
            self.targetWorkersExpression = targetWorkersExpression
            self.taskQueueName = taskQueueName
            self.taskQueueSid = taskQueueSid
            self.ordering = ordering
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("ActivitySid")
        public var activitySid: String?
        @Named("Attributes")
        public var attributes: String?

        public init(friendlyName: String, activitySid: String? = nil, attributes: String? = nil) {
            self.friendlyName = friendlyName
            self.activitySid = activitySid
            self.attributes = attributes
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("ActivitySid")
        public var activitySid: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("RejectPendingReservations")
        public var rejectPendingReservations: Bool?

        public init(activitySid: String? = nil, attributes: String? = nil, friendlyName: String? = nil, rejectPendingReservations: Bool? = nil) {
            self.activitySid = activitySid
            self.attributes = attributes
            self.friendlyName = friendlyName
            self.rejectPendingReservations = rejectPendingReservations
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers {
    public enum Reply {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var workers: [Twilio.Taskrouter.WorkspaceWorker]?
        public var meta: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.List.Meta?

        public init(workers: [Twilio.Taskrouter.WorkspaceWorker]? = nil, meta: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.List.Meta? = nil) {
            self.workers = workers
            self.meta = meta
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.ListHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.List {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.CreateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.GetHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.DeleteHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}
