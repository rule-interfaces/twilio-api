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
public import Twilio_API_Studio_Types

extension TwilioStudioContracts.API.V2.Flows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Executions: Executions.Interface, Sendable {
        public protocol Interface {
            var context: TwilioStudioContracts.API.V2.Flows.Executions.Context { get }
            var steps: TwilioStudioContracts.API.V2.Flows.Executions.Steps { get }
            func list(
                flowSid: String,
                _ query: TwilioStudioContracts.API.V2.Flows.Executions.Request.ListQuery
            ) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V2.Flows.Executions.Reply.List
            func create(flowSid: String, _ request: TwilioStudioContracts.API.V2.Flows.Executions.Request.Create) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowExecution
            func get(flowSid: String, executionSid: String) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowExecution
            func update(
                flowSid: String,
                executionSid: String,
                _ request: TwilioStudioContracts.API.V2.Flows.Executions.Request.Update
            ) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowExecution
            func delete(flowSid: String, executionSid: String) async throws(Twilio.Studio.Failure)
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions: HTTP.Interface {}

extension TwilioStudioContracts.API.V2.Flows.Executions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Flows"
        \.flowSid
        "Executions"
        HTTP.Query.form(TwilioStudioContracts.API.V2.Flows.Executions.Request.ListQuery.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Flows"
        \.flowSid
        "Executions"
        HTTP.Body.form(TwilioStudioContracts.API.V2.Flows.Executions.Request.Create.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Flows"
        \.flowSid
        "Executions"
        \.executionSid
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Flows"
        \.flowSid
        "Executions"
        \.executionSid
        HTTP.Body.form(TwilioStudioContracts.API.V2.Flows.Executions.Request.Update.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Flows"
        \.flowSid
        "Executions"
        \.executionSid
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions {
    public enum Request {}
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: TwilioStudioContracts.API.V2.Flows.Executions.Request.ListQuery.Status?
        @Named("DateCreatedFrom")
        public var dateCreatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreatedTo")
        public var dateCreatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioStudioContracts.API.V2.Flows.Executions.Request.ListQuery.Status? = nil,
            dateCreatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.dateCreatedFrom = dateCreatedFrom
            self.dateCreatedTo = dateCreatedTo
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("To")
        public var to: String
        @Named("From")
        public var from: String
        @Named("Parameters")
        public var parameters: [String: String]?

        public init(to: String, from: String, parameters: [String: String]? = nil) {
            self.to = to
            self.from = from
            self.parameters = parameters
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioStudioContracts.API.V2.Flows.Executions.Request.Update.Status

        public init(status: TwilioStudioContracts.API.V2.Flows.Executions.Request.Update.Status) {
            self.status = status
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions {
    public enum Reply {}
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var executions: [Twilio.Studio.V2FlowExecution]?
        public var meta: TwilioStudioContracts.API.V2.Flows.Executions.Reply.List.Meta?

        public init(executions: [Twilio.Studio.V2FlowExecution]? = nil, meta: TwilioStudioContracts.API.V2.Flows.Executions.Reply.List.Meta? = nil) {
            self.executions = executions
            self.meta = meta
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case ended
    }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Reply.List {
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

extension TwilioStudioContracts.API.V2.Flows.Executions.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioStudioContracts.API.V2.Flows.Executions.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case ended
    }
}
