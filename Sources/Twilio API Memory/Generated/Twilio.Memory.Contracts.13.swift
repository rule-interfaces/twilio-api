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
    public struct DataMappings: DataMappings.Interface, Sendable {
        public protocol Interface {
            func list(storeId: String, _ query: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery) async throws(Twilio.Memory.Failure) -> Twilio.Memory.DataMappingList
            func create(
                storeId: String,
                _ request: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.Create
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.CreateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Create>
            func get(
                storeId: String,
                dataMappingId: String
            ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.GetHeaders, Twilio.Memory.DataMapping>
            func update(
                storeId: String,
                dataMappingId: String,
                _ headers: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.UpdateHeaders,
                _ request: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.Update
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.UpdateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Update>
            func delete(
                storeId: String,
                dataMappingId: String
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.DeleteHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Delete>
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ControlPlane/Stores"
        \.storeId
        "DataMappings"
        HTTP.Query.form(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.self)
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ControlPlane/Stores"
        \.storeId
        "DataMappings"
        HTTP.Body.json(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.CreateHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Create.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Create.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ControlPlane/Stores"
        \.storeId
        "DataMappings"
        \.dataMappingId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Memory.DataMapping.Codec>>,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Memory.DataMapping.coder)),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/ControlPlane/Stores"
        \.storeId
        "DataMappings"
        \.dataMappingId
        HTTP.Header.record(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Update.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Update.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/ControlPlane/Stores"
        \.storeId
        "DataMappings"
        \.dataMappingId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Delete.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Delete.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.OrderBy?
        public var type: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.TypeValue?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.OrderBy? = nil,
            type: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.TypeValue? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
            self.type = type
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        @Named("mappingTo")
        public var mappingTo: Twilio.Memory.DataMappingToTraits
        @Named("mappingFrom")
        public var mappingFrom: Twilio.Memory.DataMappingFromTypes
        public var description: String?
        @Named("isEnabled")
        public var isEnabled: Bool?

        public init(displayName: String, mappingTo: Twilio.Memory.DataMappingToTraits, mappingFrom: Twilio.Memory.DataMappingFromTypes, description: String? = nil, isEnabled: Bool? = nil) {
            self.displayName = displayName
            self.mappingTo = mappingTo
            self.mappingFrom = mappingFrom
            self.description = description
            self.isEnabled = isEnabled
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var description: String?
        @Named("isEnabled")
        public var isEnabled: Bool?
        @Named("mappingTo")
        public var mappingTo: Twilio.Memory.DataMappingToTraits?

        public init(displayName: String? = nil, description: String? = nil, isEnabled: Bool? = nil, mappingTo: Twilio.Memory.DataMappingToTraits? = nil) {
            self.displayName = displayName
            self.description = description
            self.isEnabled = isEnabled
            self.mappingTo = mappingTo
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ingress = "INGRESS"
        case datasetCloudapp = "DATASET_CLOUDAPP"
        case datasetWarehouse = "DATASET_WAREHOUSE"
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.CreateHeaders {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.UpdateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.UpdateHeaders {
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

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.DeleteHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.DeleteHeaders {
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
