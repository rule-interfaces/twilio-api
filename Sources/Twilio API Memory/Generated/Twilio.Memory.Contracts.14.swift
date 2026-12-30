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
public import Twilio_API_Memory_Types

extension TwilioMemoryContracts.API.V1.ControlPlane {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var identityResolutionSettings: TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings { get }
            var traitGroups: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups { get }
            var dataMappings: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings { get }
            func list(_ query: TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.ListQuery) async throws(Twilio.Memory.Failure) -> Twilio.Memory.ServiceList
            func create(
                _ request: TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.Create
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.CreateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Create>
            func get(storeId: String) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.GetHeaders, Twilio.Memory.Store>
            func update(
                storeId: String,
                _ headers: TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.UpdateHeaders,
                _ request: TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.Update
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.UpdateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Update>
            func delete(
                storeId: String
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.DeleteHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Delete>
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ControlPlane/Stores"
        HTTP.Query.form(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.ListQuery.self)
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ControlPlane/Stores"
        HTTP.Body.json(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.CreateHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Create.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Create.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ControlPlane/Stores"
        \.storeId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Memory.Store.Codec>>,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Memory.Store.coder)),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/ControlPlane/Stores"
        \.storeId
        HTTP.Header.record(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Update.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Update.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/ControlPlane/Stores"
        \.storeId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Delete.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Delete.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.ListQuery.OrderBy?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.ListQuery.OrderBy? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.CreateHeaders {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.UpdateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.UpdateHeaders {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.DeleteHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.DeleteHeaders {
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
