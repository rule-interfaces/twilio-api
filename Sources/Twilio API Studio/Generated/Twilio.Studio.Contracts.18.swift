public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension TwilioStudioContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flows: Flows.Interface, Sendable {
        public protocol Interface {
            var executions: TwilioStudioContracts.API.V2.Flows.Executions { get }
            var validate: TwilioStudioContracts.API.V2.Flows.Validate { get }
            var revisions: TwilioStudioContracts.API.V2.Flows.Revisions { get }
            var testUsers: TwilioStudioContracts.API.V2.Flows.TestUsers { get }
            func list(_ query: TwilioStudioContracts.API.V2.Flows.Request.ListQuery) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V2.Flows.Reply.List
            func create(_ request: TwilioStudioContracts.API.V2.Flows.Request.Create) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2Flow
            func get(flowSid: String) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2Flow
            func update(flowSid: String, _ request: TwilioStudioContracts.API.V2.Flows.Request.Update) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2Flow
            func delete(flowSid: String) async throws(Twilio.Studio.Failure)
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows: HTTP.Interface {}

extension TwilioStudioContracts.API.V2.Flows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Flows"
        HTTP.Query.form(TwilioStudioContracts.API.V2.Flows.Request.ListQuery.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Flows"
        HTTP.Body.form(TwilioStudioContracts.API.V2.Flows.Request.Create.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Flows"
        \.flowSid
    }
}

extension TwilioStudioContracts.API.V2.Flows.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v2/Flows/Validate")
        "v2/Flows"
        \.flowSid
        HTTP.Body.form(TwilioStudioContracts.API.V2.Flows.Request.Update.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Flows"
        \.flowSid
    }
}

extension TwilioStudioContracts.API.V2.Flows {
    public enum Request {}
}

extension TwilioStudioContracts.API.V2.Flows.Request {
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

extension TwilioStudioContracts.API.V2.Flows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Status")
        public var status: TwilioStudioContracts.API.V2.Flows.Request.Create.Status
        @Named("Definition")
        public var definition: [String: String]
        @Named("CommitMessage")
        public var commitMessage: String?
        @Named("AuthorSid")
        public var authorSid: String?

        public init(friendlyName: String, status: TwilioStudioContracts.API.V2.Flows.Request.Create.Status, definition: [String: String], commitMessage: String? = nil, authorSid: String? = nil) {
            self.friendlyName = friendlyName
            self.status = status
            self.definition = definition
            self.commitMessage = commitMessage
            self.authorSid = authorSid
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioStudioContracts.API.V2.Flows.Request.Update.Status
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Definition")
        public var definition: [String: String]?
        @Named("CommitMessage")
        public var commitMessage: String?
        @Named("AuthorSid")
        public var authorSid: String?

        public init(
            status: TwilioStudioContracts.API.V2.Flows.Request.Update.Status,
            friendlyName: String? = nil,
            definition: [String: String]? = nil,
            commitMessage: String? = nil,
            authorSid: String? = nil
        ) {
            self.status = status
            self.friendlyName = friendlyName
            self.definition = definition
            self.commitMessage = commitMessage
            self.authorSid = authorSid
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows {
    public enum Reply {}
}

extension TwilioStudioContracts.API.V2.Flows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var flows: [Twilio.Studio.V2Flow]?
        public var meta: TwilioStudioContracts.API.V2.Flows.Reply.List.Meta?

        public init(flows: [Twilio.Studio.V2Flow]? = nil, meta: TwilioStudioContracts.API.V2.Flows.Reply.List.Meta? = nil) {
            self.flows = flows
            self.meta = meta
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Reply.List {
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

extension TwilioStudioContracts.API.V2.Flows.Request.Create.Status {
    public var description: String { rawValue }
}

extension TwilioStudioContracts.API.V2.Flows.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case published
    }
}

extension TwilioStudioContracts.API.V2.Flows.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioStudioContracts.API.V2.Flows.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case published
    }
}
