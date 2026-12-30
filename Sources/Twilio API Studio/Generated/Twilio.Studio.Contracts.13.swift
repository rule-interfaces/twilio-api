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
public import Twilio_API_Studio_Types

extension TwilioStudioContracts.API.V2.Flows.Executions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            var context: TwilioStudioContracts.API.V2.Flows.Executions.Steps.Context { get }
            func list(
                flowSid: String,
                executionSid: String,
                _ query: TwilioStudioContracts.API.V2.Flows.Executions.Steps.Request.ListQuery
            ) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V2.Flows.Executions.Steps.Reply.List
            func get(flowSid: String, executionSid: String, stepSid: String) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowExecutionStep
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Steps: HTTP.Interface {}

extension TwilioStudioContracts.API.V2.Flows.Executions.Steps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Flows"
        \.flowSid
        "Executions"
        \.executionSid
        "Steps"
        HTTP.Query.form(TwilioStudioContracts.API.V2.Flows.Executions.Steps.Request.ListQuery.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Steps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Flows"
        \.flowSid
        "Executions"
        \.executionSid
        "Steps"
        \.stepSid
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Steps {
    public enum Request {}
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Steps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Steps {
    public enum Reply {}
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Steps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var steps: [Twilio.Studio.V2FlowExecutionStep]?
        public var meta: TwilioStudioContracts.API.V2.Flows.Executions.Steps.Reply.List.Meta?

        public init(steps: [Twilio.Studio.V2FlowExecutionStep]? = nil, meta: TwilioStudioContracts.API.V2.Flows.Executions.Steps.Reply.List.Meta? = nil) {
            self.steps = steps
            self.meta = meta
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Steps.Reply.List {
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
