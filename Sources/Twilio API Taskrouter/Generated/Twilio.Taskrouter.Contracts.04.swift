public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Taskrouter_Types

extension TwilioTaskrouterContracts.API.V1.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var reservations: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations { get }
            func list(
                workspaceSid: String,
                _ query: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.ListQuery
            ) async throws(Twilio.Taskrouter.Failure)
                -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.List>
            func create(
                workspaceSid: String,
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Create
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceTask>
            func get(
                workspaceSid: String,
                taskSid: String
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTask>
            func update(
                workspaceSid: String,
                taskSid: String,
                _ headers: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.UpdateHeaders,
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceTask>
            func delete(
                workspaceSid: String,
                taskSid: String,
                _ headers: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.DeleteHeaders
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks: HTTP.Interface {}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "Tasks"
        HTTP.Query.form(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.List.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.List.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Workspaces"
        \.workspaceSid
        "Tasks"
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTask.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTask.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "Tasks"
        \.taskSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTask.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTask.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Workspaces"
        \.workspaceSid
        "Tasks"
        \.taskSid
        HTTP.Header.record(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.UpdateHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTask.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTask.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Workspaces"
        \.workspaceSid
        "Tasks"
        \.taskSid
        HTTP.Header.record(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.DeleteHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Twilio.Taskrouter.Failure.refusal)
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks {
    public enum Request {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Priority")
        public var priority: Int64?
        @Named("AssignmentStatus")
        public var assignmentStatus: [String]?
        @Named("WorkflowSid")
        public var workflowSid: String?
        @Named("WorkflowName")
        public var workflowName: String?
        @Named("TaskQueueSid")
        public var taskQueueSid: String?
        @Named("TaskQueueName")
        public var taskQueueName: String?
        @Named("EvaluateTaskAttributes")
        public var evaluateTaskAttributes: String?
        @Named("RoutingTarget")
        public var routingTarget: String?
        @Named("Ordering")
        public var ordering: String?
        @Named("HasAddons")
        public var hasAddons: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            priority: Int64? = nil,
            assignmentStatus: [String]? = nil,
            workflowSid: String? = nil,
            workflowName: String? = nil,
            taskQueueSid: String? = nil,
            taskQueueName: String? = nil,
            evaluateTaskAttributes: String? = nil,
            routingTarget: String? = nil,
            ordering: String? = nil,
            hasAddons: Bool? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.priority = priority
            self.assignmentStatus = assignmentStatus
            self.workflowSid = workflowSid
            self.workflowName = workflowName
            self.taskQueueSid = taskQueueSid
            self.taskQueueName = taskQueueName
            self.evaluateTaskAttributes = evaluateTaskAttributes
            self.routingTarget = routingTarget
            self.ordering = ordering
            self.hasAddons = hasAddons
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Timeout")
        public var timeout: Int64?
        @Named("Priority")
        public var priority: Int64?
        @Named("TaskChannel")
        public var taskChannel: String?
        @Named("WorkflowSid")
        public var workflowSid: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("VirtualStartTime")
        public var virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("RoutingTarget")
        public var routingTarget: String?
        @Named("IgnoreCapacity")
        public var ignoreCapacity: String?
        @Named("TaskQueueSid")
        public var taskQueueSid: String?

        public init(
            timeout: Int64? = nil,
            priority: Int64? = nil,
            taskChannel: String? = nil,
            workflowSid: String? = nil,
            attributes: String? = nil,
            virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            routingTarget: String? = nil,
            ignoreCapacity: String? = nil,
            taskQueueSid: String? = nil
        ) {
            self.timeout = timeout
            self.priority = priority
            self.taskChannel = taskChannel
            self.workflowSid = workflowSid
            self.attributes = attributes
            self.virtualStartTime = virtualStartTime
            self.routingTarget = routingTarget
            self.ignoreCapacity = ignoreCapacity
            self.taskQueueSid = taskQueueSid
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Attributes")
        public var attributes: String?
        @Named("AssignmentStatus")
        public var assignmentStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update.AssignmentStatus?
        @Named("Reason")
        public var reason: String?
        @Named("Priority")
        public var priority: Int64?
        @Named("TaskChannel")
        public var taskChannel: String?
        @Named("VirtualStartTime")
        public var virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            attributes: String? = nil,
            assignmentStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update.AssignmentStatus? = nil,
            reason: String? = nil,
            priority: Int64? = nil,
            taskChannel: String? = nil,
            virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.attributes = attributes
            self.assignmentStatus = assignmentStatus
            self.reason = reason
            self.priority = priority
            self.taskChannel = taskChannel
            self.virtualStartTime = virtualStartTime
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks {
    public enum Reply {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tasks: [Twilio.Taskrouter.WorkspaceTask]?
        public var meta: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.List.Meta?

        public init(tasks: [Twilio.Taskrouter.WorkspaceTask]? = nil, meta: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.List.Meta? = nil) {
            self.tasks = tasks
            self.meta = meta
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.ListHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.ListHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.List {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.CreateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.CreateHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.GetHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.GetHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update.AssignmentStatus {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update {
    public enum AssignmentStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case reserved
        case assigned
        case canceled
        case completed
        case wrapping
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.UpdateHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.DeleteHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.DeleteHeaders {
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
