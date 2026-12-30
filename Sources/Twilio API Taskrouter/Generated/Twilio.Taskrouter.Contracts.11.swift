public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statistics: Statistics.Interface, Sendable {
        public protocol Interface {
            func get(
                workspaceSid: String,
                workerSid: String,
                _ query: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request.GetWorkspaceSidWorkerSidQuery
            ) async throws(Twilio.Taskrouter.Failure)
                -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidWorkerSidHeaders, Twilio.Taskrouter.WorkspaceWorkerInstanceStatistics>
            func get(
                workspaceSid: String,
                _ query: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request.GetWorkspaceSidQuery
            ) async throws(Twilio.Taskrouter.Failure)
                -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidQueryHeaders, Twilio.Taskrouter.WorkspaceWorkerStatistics>
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics: HTTP.Interface {}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.GetWorkspaceSidWorkerSid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "Workers"
        \.workerSid
        "Statistics"
        HTTP.Query.form(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request.GetWorkspaceSidWorkerSidQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidWorkerSidHeaders>,
                HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceWorkerInstanceStatistics.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidWorkerSidHeaders.self),
                HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceWorkerInstanceStatistics.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.GetWorkspaceSidQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "Workers/Statistics"
        HTTP.Query.form(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request.GetWorkspaceSidQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidQueryHeaders>,
                HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceWorkerStatistics.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidQueryHeaders.self),
                HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceWorkerStatistics.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics {
    public enum Request {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetWorkspaceSidWorkerSidQuery: Hashable, Sendable, Form.Coded {
        @Named("Minutes")
        public var minutes: Int64?
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("TaskChannel")
        public var taskChannel: String?

        public init(minutes: Int64? = nil, startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, taskChannel: String? = nil) {
            self.minutes = minutes
            self.startDate = startDate
            self.endDate = endDate
            self.taskChannel = taskChannel
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetWorkspaceSidQuery: Hashable, Sendable, Form.Coded {
        @Named("Minutes")
        public var minutes: Int64?
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("TaskQueueSid")
        public var taskQueueSid: String?
        @Named("TaskQueueName")
        public var taskQueueName: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("TaskChannel")
        public var taskChannel: String?

        public init(
            minutes: Int64? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            taskQueueSid: String? = nil,
            taskQueueName: String? = nil,
            friendlyName: String? = nil,
            taskChannel: String? = nil
        ) {
            self.minutes = minutes
            self.startDate = startDate
            self.endDate = endDate
            self.taskQueueSid = taskQueueSid
            self.taskQueueName = taskQueueName
            self.friendlyName = friendlyName
            self.taskChannel = taskChannel
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics {
    public enum Reply {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply {
    public struct GetWorkspaceSidWorkerSidHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply {
    public struct GetWorkspaceSidQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidWorkerSidHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidWorkerSidHeaders {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidQueryHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidQueryHeaders {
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
