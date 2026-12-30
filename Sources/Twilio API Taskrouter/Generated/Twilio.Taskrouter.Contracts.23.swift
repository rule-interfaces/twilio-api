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

extension TwilioTaskrouterContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var activities: TwilioTaskrouterContracts.API.V1.Workspaces.Activities { get }
            var events: TwilioTaskrouterContracts.API.V1.Workspaces.Events { get }
            var tasks: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks { get }
            var taskChannels: TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels { get }
            var taskQueues: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues { get }
            var workers: TwilioTaskrouterContracts.API.V1.Workspaces.Workers { get }
            var workflows: TwilioTaskrouterContracts.API.V1.Workspaces.Workflows { get }
            var cumulativeStatistics: TwilioTaskrouterContracts.API.V1.Workspaces.CumulativeStatistics { get }
            var realTimeStatistics: TwilioTaskrouterContracts.API.V1.Workspaces.RealTimeStatistics { get }
            var statistics: TwilioTaskrouterContracts.API.V1.Workspaces.Statistics { get }
            func list(
                _ query: TwilioTaskrouterContracts.API.V1.Workspaces.Request.ListQuery
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Reply.List>
            func create(
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.CreateHeaders, Twilio.Taskrouter.Workspace>
            func get(workspaceSid: String) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.GetHeaders, Twilio.Taskrouter.Workspace>
            func update(
                workspaceSid: String,
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.UpdateHeaders, Twilio.Taskrouter.Workspace>
            func delete(workspaceSid: String) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces: HTTP.Interface {}

extension TwilioTaskrouterContracts.API.V1.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        HTTP.Query.form(TwilioTaskrouterContracts.API.V1.Workspaces.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.List.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Reply.ListHeaders.self), HTTP.Reply.JSON(TwilioTaskrouterContracts.API.V1.Workspaces.Reply.List.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Workspaces"
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.Workspace.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.Workspace.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.Workspace.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.Workspace.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Workspaces"
        \.workspaceSid
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Reply.UpdateHeaders>, HTTP.Reply.JSON<Twilio.Taskrouter.Workspace.Codec>>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Taskrouter.Workspace.coder)),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Workspaces"
        \.workspaceSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Twilio.Taskrouter.Failure.refusal)
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces {
    public enum Request {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(friendlyName: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("EventCallbackUrl")
        public var eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("EventsFilter")
        public var eventsFilter: String?
        @Named("MultiTaskEnabled")
        public var multiTaskEnabled: Bool?
        @Named("Template")
        public var template: String?
        @Named("PrioritizeQueueOrder")
        public var prioritizeQueueOrder: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create.PrioritizeQueueOrder?

        public init(
            friendlyName: String,
            eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            eventsFilter: String? = nil,
            multiTaskEnabled: Bool? = nil,
            template: String? = nil,
            prioritizeQueueOrder: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create.PrioritizeQueueOrder? = nil
        ) {
            self.friendlyName = friendlyName
            self.eventCallbackUrl = eventCallbackUrl
            self.eventsFilter = eventsFilter
            self.multiTaskEnabled = multiTaskEnabled
            self.template = template
            self.prioritizeQueueOrder = prioritizeQueueOrder
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("DefaultActivitySid")
        public var defaultActivitySid: String?
        @Named("EventCallbackUrl")
        public var eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("EventsFilter")
        public var eventsFilter: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("MultiTaskEnabled")
        public var multiTaskEnabled: Bool?
        @Named("TimeoutActivitySid")
        public var timeoutActivitySid: String?
        @Named("PrioritizeQueueOrder")
        public var prioritizeQueueOrder: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update.PrioritizeQueueOrder?

        public init(
            defaultActivitySid: String? = nil,
            eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            eventsFilter: String? = nil,
            friendlyName: String? = nil,
            multiTaskEnabled: Bool? = nil,
            timeoutActivitySid: String? = nil,
            prioritizeQueueOrder: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update.PrioritizeQueueOrder? = nil
        ) {
            self.defaultActivitySid = defaultActivitySid
            self.eventCallbackUrl = eventCallbackUrl
            self.eventsFilter = eventsFilter
            self.friendlyName = friendlyName
            self.multiTaskEnabled = multiTaskEnabled
            self.timeoutActivitySid = timeoutActivitySid
            self.prioritizeQueueOrder = prioritizeQueueOrder
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces {
    public enum Reply {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var workspaces: [Twilio.Taskrouter.Workspace]?
        public var meta: TwilioTaskrouterContracts.API.V1.Workspaces.Reply.List.Meta?

        public init(workspaces: [Twilio.Taskrouter.Workspace]? = nil, meta: TwilioTaskrouterContracts.API.V1.Workspaces.Reply.List.Meta? = nil) {
            self.workspaces = workspaces
            self.meta = meta
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.ListHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.ListHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.List {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create.PrioritizeQueueOrder {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create {
    public enum PrioritizeQueueOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fifo = "FIFO"
        case lifo = "LIFO"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.CreateHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.CreateHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.GetHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.GetHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update.PrioritizeQueueOrder {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update {
    public enum PrioritizeQueueOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fifo = "FIFO"
        case lifo = "LIFO"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.UpdateHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.UpdateHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Reply.DeleteHeaders {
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
