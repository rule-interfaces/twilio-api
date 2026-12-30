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
    public struct TaskQueues: TaskQueues.Interface, Sendable {
        public protocol Interface {
            var realTimeStatistics: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics { get }
            var cumulativeStatistics: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics { get }
            var statistics: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics { get }
            func list(
                workspaceSid: String,
                _ query: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.ListQuery
            ) async throws(Twilio.Taskrouter.Failure)
                -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.List>
            func create(
                workspaceSid: String,
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceTaskQueue>
            func get(
                workspaceSid: String,
                taskQueueSid: String
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTaskQueue>
            func update(
                workspaceSid: String,
                taskQueueSid: String,
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceTaskQueue>
            func delete(
                workspaceSid: String,
                taskQueueSid: String
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues: HTTP.Interface {}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "TaskQueues"
        HTTP.Query.form(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.List.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.List.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Workspaces"
        \.workspaceSid
        "TaskQueues"
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTaskQueue.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTaskQueue.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Workspaces/{}/TaskQueues/Statistics")
        "v1/Workspaces"
        \.workspaceSid
        "TaskQueues"
        \.taskQueueSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTaskQueue.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTaskQueue.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/Workspaces/{}/TaskQueues/RealTimeStatistics")
        "v1/Workspaces"
        \.workspaceSid
        "TaskQueues"
        \.taskQueueSid
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTaskQueue.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTaskQueue.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Workspaces"
        \.workspaceSid
        "TaskQueues"
        \.taskQueueSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Twilio.Taskrouter.Failure.refusal)
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues {
    public enum Request {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("EvaluateWorkerAttributes")
        public var evaluateWorkerAttributes: String?
        @Named("WorkerSid")
        public var workerSid: String?
        @Named("Ordering")
        public var ordering: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            friendlyName: String? = nil,
            evaluateWorkerAttributes: String? = nil,
            workerSid: String? = nil,
            ordering: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.evaluateWorkerAttributes = evaluateWorkerAttributes
            self.workerSid = workerSid
            self.ordering = ordering
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("TargetWorkers")
        public var targetWorkers: String?
        @Named("MaxReservedWorkers")
        public var maxReservedWorkers: Int64?
        @Named("TaskOrder")
        public var taskOrder: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create.TaskOrder?
        @Named("ReservationActivitySid")
        public var reservationActivitySid: String?
        @Named("AssignmentActivitySid")
        public var assignmentActivitySid: String?

        public init(
            friendlyName: String,
            targetWorkers: String? = nil,
            maxReservedWorkers: Int64? = nil,
            taskOrder: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create.TaskOrder? = nil,
            reservationActivitySid: String? = nil,
            assignmentActivitySid: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.targetWorkers = targetWorkers
            self.maxReservedWorkers = maxReservedWorkers
            self.taskOrder = taskOrder
            self.reservationActivitySid = reservationActivitySid
            self.assignmentActivitySid = assignmentActivitySid
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("TargetWorkers")
        public var targetWorkers: String?
        @Named("ReservationActivitySid")
        public var reservationActivitySid: String?
        @Named("AssignmentActivitySid")
        public var assignmentActivitySid: String?
        @Named("MaxReservedWorkers")
        public var maxReservedWorkers: Int64?
        @Named("TaskOrder")
        public var taskOrder: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update.TaskOrder?

        public init(
            friendlyName: String? = nil,
            targetWorkers: String? = nil,
            reservationActivitySid: String? = nil,
            assignmentActivitySid: String? = nil,
            maxReservedWorkers: Int64? = nil,
            taskOrder: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update.TaskOrder? = nil
        ) {
            self.friendlyName = friendlyName
            self.targetWorkers = targetWorkers
            self.reservationActivitySid = reservationActivitySid
            self.assignmentActivitySid = assignmentActivitySid
            self.maxReservedWorkers = maxReservedWorkers
            self.taskOrder = taskOrder
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues {
    public enum Reply {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var taskQueues: [Twilio.Taskrouter.WorkspaceTaskQueue]?
        public var meta: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.List.Meta?

        public init(taskQueues: [Twilio.Taskrouter.WorkspaceTaskQueue]? = nil, meta: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.List.Meta? = nil) {
            self.taskQueues = taskQueues
            self.meta = meta
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.ListHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.ListHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.List {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create.TaskOrder {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create {
    public enum TaskOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fifo = "FIFO"
        case lifo = "LIFO"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.CreateHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.CreateHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.GetHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.GetHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update.TaskOrder {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update {
    public enum TaskOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fifo = "FIFO"
        case lifo = "LIFO"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.UpdateHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.DeleteHeaders {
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
