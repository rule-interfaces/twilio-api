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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CumulativeStatistics: CumulativeStatistics.Interface, Sendable {
        public protocol Interface {
            func get(
                workspaceSid: String,
                taskQueueSid: String,
                _ query: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Request.GetQuery
            ) async throws(Twilio.Taskrouter.Failure)
                -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTaskQueueCumulativeStatistics>
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics: HTTP.Interface {}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "TaskQueues"
        \.taskQueueSid
        "CumulativeStatistics"
        HTTP.Query.form(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTaskQueueCumulativeStatistics.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTaskQueueCumulativeStatistics.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics {
    public enum Request {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Minutes")
        public var minutes: Int64?
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("TaskChannel")
        public var taskChannel: String?
        @Named("SplitByWaitTime")
        public var splitByWaitTime: String?

        public init(
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minutes: Int64? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            taskChannel: String? = nil,
            splitByWaitTime: String? = nil
        ) {
            self.endDate = endDate
            self.minutes = minutes
            self.startDate = startDate
            self.taskChannel = taskChannel
            self.splitByWaitTime = splitByWaitTime
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics {
    public enum Reply {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Reply {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Reply.GetHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Reply.GetHeaders {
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
