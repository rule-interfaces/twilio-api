import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Knowledge_Types

extension TwilioKnowledgeContracts.API.V2.ControlPlane {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KnowledgeBases: KnowledgeBases.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.ListQuery) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.KnowledgeBaseList
            func create(
                _ request: TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.Create
            ) async throws(Twilio.Knowledge.Failure)
                -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.CreateHeaders, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Create>
            func get(
                kbId: String
            ) async throws(Twilio.Knowledge.Failure) -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.GetHeaders, Twilio.Knowledge.KnowledgeBase>
            func update(
                kbId: String,
                _ headers: TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.UpdateHeaders,
                _ request: TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.Update
            ) async throws(Twilio.Knowledge.Failure)
                -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.UpdateHeaders, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Update>
            func delete(
                kbId: String
            ) async throws(Twilio.Knowledge.Failure)
                -> HTTP.Reply.Message<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.DeleteHeaders, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Delete>
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases: HTTP.Interface {}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ControlPlane/KnowledgeBases"
        HTTP.Query.form(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.ListQuery.self)
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/ControlPlane/KnowledgeBases"
        HTTP.Body.json(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.CreateHeaders>,
                HTTP.Reply.JSON<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Create.Codec>
            >,
            Twilio.Knowledge.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Create.coder)
            ),
            or: Twilio.Knowledge.Failure.refusal
        )
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ControlPlane/KnowledgeBases"
        \.kbId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Knowledge.KnowledgeBase.Codec>
            >,
            Twilio.Knowledge.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Knowledge.KnowledgeBase.coder)),
            or: Twilio.Knowledge.Failure.refusal
        )
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/ControlPlane/KnowledgeBases"
        \.kbId
        HTTP.Header.record(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Update.Codec>
            >,
            Twilio.Knowledge.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Update.coder)
            ),
            or: Twilio.Knowledge.Failure.refusal
        )
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/ControlPlane/KnowledgeBases"
        \.kbId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Delete.Codec>
            >,
            Twilio.Knowledge.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.Delete.coder)
            ),
            or: Twilio.Knowledge.Failure.refusal
        )
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases {
    public enum Request {}
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.ListQuery.OrderBy?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, orderBy: TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.ListQuery.OrderBy? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var description: String?

        public init(displayName: String, description: String? = nil) {
            self.displayName = displayName
            self.description = description
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?

        public init(displayName: String? = nil, description: String? = nil) {
            self.displayName = displayName
            self.description = description
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases {
    public enum Reply {}
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var location: String?
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("statusUrl")
        public var statusUrl: String?

        public init(message: String? = nil, statusUrl: String? = nil) {
            self.message = message
            self.statusUrl = statusUrl
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var location: String?
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("statusUrl")
        public var statusUrl: String?

        public init(message: String? = nil, statusUrl: String? = nil) {
            self.message = message
            self.statusUrl = statusUrl
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var location: String?
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("statusUrl")
        public var statusUrl: String?

        public init(message: String? = nil, statusUrl: String? = nil) {
            self.message = message
            self.statusUrl = statusUrl
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Location")
        public var location: String?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.UpdateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Location")
        public var location: String?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.DeleteHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Location")
        public var location: String?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}
