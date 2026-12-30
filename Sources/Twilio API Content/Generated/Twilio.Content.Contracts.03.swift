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
public import Twilio_API_Content_Types

extension TwilioContentContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            var approvalRequests: TwilioContentContracts.API.V1.Content.ApprovalRequests { get }
            func list(_ query: TwilioContentContracts.API.V1.Content.Request.ListQuery) async throws(Twilio.Content.Failure) -> TwilioContentContracts.API.V1.Content.Reply.List
            func create(_ request: TwilioContentContracts.API.V1.Content.Request.Create) async throws(Twilio.Content.Failure) -> Twilio.Content.Content
            func get(contentSid: String) async throws(Twilio.Content.Failure) -> Twilio.Content.Content
            func update(contentSid: String, _ request: TwilioContentContracts.API.V1.Content.Request.Update) async throws(Twilio.Content.Failure) -> Twilio.Content.Content
            func delete(contentSid: String) async throws(Twilio.Content.Failure)
        }
    }
}

extension TwilioContentContracts.API.V1.Content: HTTP.Interface {}

extension TwilioContentContracts.API.V1.Content.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Content"
        HTTP.Query.form(TwilioContentContracts.API.V1.Content.Request.ListQuery.self)
    }
}

extension TwilioContentContracts.API.V1.Content.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Content"
        HTTP.Body.json(TwilioContentContracts.API.V1.Content.Request.Create.self)
    }
}

extension TwilioContentContracts.API.V1.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Content"
        \.contentSid
    }
}

extension TwilioContentContracts.API.V1.Content.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/Content"
        \.contentSid
        HTTP.Body.json(TwilioContentContracts.API.V1.Content.Request.Update.self)
    }
}

extension TwilioContentContracts.API.V1.Content.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Content"
        \.contentSid
    }
}

extension TwilioContentContracts.API.V1.Content {
    public enum Request {}
}

extension TwilioContentContracts.API.V1.Content.Request {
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

extension TwilioContentContracts.API.V1.Content.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var types: Twilio.Content.Types
        public var friendlyName: String?
        public var variables: [String: String]?

        @inline(never)
        public init(language: String, types: Twilio.Content.Types, friendlyName: String? = nil, variables: [String: String]? = nil) {
            self.language = language
            self.types = types
            self.friendlyName = friendlyName
            self.variables = variables
        }
    }
}

extension TwilioContentContracts.API.V1.Content.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var types: Twilio.Content.Types
        public var friendlyName: String?
        public var variables: [String: String]?
        public var language: String?

        @inline(never)
        public init(types: Twilio.Content.Types, friendlyName: String? = nil, variables: [String: String]? = nil, language: String? = nil) {
            self.types = types
            self.friendlyName = friendlyName
            self.variables = variables
            self.language = language
        }
    }
}

extension TwilioContentContracts.API.V1.Content {
    public enum Reply {}
}

extension TwilioContentContracts.API.V1.Content.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var contents: [Twilio.Content.Content]?
        public var meta: TwilioContentContracts.API.V1.Content.Reply.List.Meta?

        public init(contents: [Twilio.Content.Content]? = nil, meta: TwilioContentContracts.API.V1.Content.Reply.List.Meta? = nil) {
            self.contents = contents
            self.meta = meta
        }
    }
}

extension TwilioContentContracts.API.V1.Content.Reply.List {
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
