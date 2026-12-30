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

extension TwilioStudioContracts.API.V1.Flows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Engagements: Engagements.Interface, Sendable {
        public protocol Interface {
            var context: TwilioStudioContracts.API.V1.Flows.Engagements.Context { get }
            var steps: TwilioStudioContracts.API.V1.Flows.Engagements.Steps { get }
            func list(
                flowSid: String,
                _ query: TwilioStudioContracts.API.V1.Flows.Engagements.Request.ListQuery
            ) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V1.Flows.Engagements.Reply.List
            func create(flowSid: String, _ request: TwilioStudioContracts.API.V1.Flows.Engagements.Request.Create) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowEngagement
            func get(flowSid: String, engagementSid: String) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowEngagement
            func delete(flowSid: String, engagementSid: String) async throws(Twilio.Studio.Failure)
        }
    }
}

extension TwilioStudioContracts.API.V1.Flows.Engagements: HTTP.Interface {}

extension TwilioStudioContracts.API.V1.Flows.Engagements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Flows"
        \.flowSid
        "Engagements"
        HTTP.Query.form(TwilioStudioContracts.API.V1.Flows.Engagements.Request.ListQuery.self)
    }
}

extension TwilioStudioContracts.API.V1.Flows.Engagements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Flows"
        \.flowSid
        "Engagements"
        HTTP.Body.form(TwilioStudioContracts.API.V1.Flows.Engagements.Request.Create.self)
    }
}

extension TwilioStudioContracts.API.V1.Flows.Engagements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Flows"
        \.flowSid
        "Engagements"
        \.engagementSid
    }
}

extension TwilioStudioContracts.API.V1.Flows.Engagements.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Flows"
        \.flowSid
        "Engagements"
        \.engagementSid
    }
}

extension TwilioStudioContracts.API.V1.Flows.Engagements {
    public enum Request {}
}

extension TwilioStudioContracts.API.V1.Flows.Engagements.Request {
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

extension TwilioStudioContracts.API.V1.Flows.Engagements.Request {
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

extension TwilioStudioContracts.API.V1.Flows.Engagements {
    public enum Reply {}
}

extension TwilioStudioContracts.API.V1.Flows.Engagements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var engagements: [Twilio.Studio.V1FlowEngagement]?
        public var meta: TwilioStudioContracts.API.V1.Flows.Engagements.Reply.List.Meta?

        public init(engagements: [Twilio.Studio.V1FlowEngagement]? = nil, meta: TwilioStudioContracts.API.V1.Flows.Engagements.Reply.List.Meta? = nil) {
            self.engagements = engagements
            self.meta = meta
        }
    }
}

extension TwilioStudioContracts.API.V1.Flows.Engagements.Reply.List {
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
