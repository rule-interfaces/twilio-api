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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TraitGroups: TraitGroups.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                _ query: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.ListQuery
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.List
            func create(
                storeId: String,
                _ request: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.CreateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Create>
            func get(
                storeId: String,
                traitGroupName: String,
                _ query: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.GetHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Get>
            func update(
                storeId: String,
                traitGroupName: String,
                _ headers: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.UpdateHeaders,
                _ request: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Update
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.UpdateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Update>
            func delete(
                storeId: String,
                traitGroupName: String
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.DeleteHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Delete>
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ControlPlane/Stores"
        \.storeId
        "TraitGroups"
        HTTP.Query.form(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.ListQuery.self)
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ControlPlane/Stores"
        \.storeId
        "TraitGroups"
        HTTP.Body.json(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.CreateHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Create.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Create.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ControlPlane/Stores"
        \.storeId
        "TraitGroups"
        \.traitGroupName
        HTTP.Query.form(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.GetHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Get.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.GetHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Get.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/ControlPlane/Stores"
        \.storeId
        "TraitGroups"
        \.traitGroupName
        HTTP.Header.record(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Update.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Update.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/ControlPlane/Stores"
        \.storeId
        "TraitGroups"
        \.traitGroupName
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Delete.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Delete.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeTraits")
        public var includeTraits: Bool?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.ListQuery.OrderBy?

        public init(
            includeTraits: Bool? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.ListQuery.OrderBy? = nil
        ) {
            self.includeTraits = includeTraits
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var description: String?
        public var traits: [String: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.Traits]?

        public init(displayName: String, description: String? = nil, traits: [String: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.Traits]? = nil) {
            self.displayName = displayName
            self.description = description
            self.traits = traits
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeTraits")
        public var includeTraits: Bool?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery.OrderBy?

        public init(
            includeTraits: Bool? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery.OrderBy? = nil
        ) {
            self.includeTraits = includeTraits
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var traits: [String: Twilio.Memory.TraitDefinition]?

        public init(description: String? = nil, traits: [String: Twilio.Memory.TraitDefinition]? = nil) {
            self.description = description
            self.traits = traits
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("traitGroups")
        public var traitGroups: [Twilio.Memory.TraitGroup]?
        public var meta: Twilio.Memory.Meta?

        public init(traitGroups: [Twilio.Memory.TraitGroup]? = nil, meta: Twilio.Memory.Meta? = nil) {
            self.traitGroups = traitGroups
            self.meta = meta
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("traitGroup")
        public var traitGroup: Twilio.Memory.TraitGroup?
        public var meta: Twilio.Memory.Meta?

        public init(traitGroup: Twilio.Memory.TraitGroup? = nil, meta: Twilio.Memory.Meta? = nil) {
            self.traitGroup = traitGroup
            self.meta = meta
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.Traits.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "NUMBER": .number
            case "BOOLEAN": .boolean
            case "ARRAY": .array
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .number: "NUMBER"
        case .boolean: "BOOLEAN"
        case .array: "ARRAY"
        case .other(let value): value
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.Traits {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case array
        case other(String)
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Traits: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public var dataType: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.Traits.DataType
        public var description: String?
        @Named("validationRule")
        public var validationRule: Twilio.Memory.ValidationRule?
        @Named("idTypePromotion")
        public var idTypePromotion: String?

        public init(
            dataType: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.Traits.DataType,
            description: String? = nil,
            validationRule: Twilio.Memory.ValidationRule? = nil,
            idTypePromotion: String? = nil
        ) {
            self.dataType = dataType
            self.description = description
            self.validationRule = validationRule
            self.idTypePromotion = idTypePromotion
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.CreateHeaders {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.UpdateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.UpdateHeaders {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.DeleteHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.DeleteHeaders {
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
