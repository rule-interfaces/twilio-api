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
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Memory_Types

extension TwilioMemoryContracts.API.V1.Stores.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Imports: Imports.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                _ query: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.ListQuery
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.List
            func create(
                storeId: String,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.Create
            ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.CreateHeaders, Twilio.Memory.ProfileImportCreatedResponse>
            func get(storeId: String, importId: String) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Stores"
        \.storeId
        "Profiles/Imports"
        HTTP.Query.form(TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.ListQuery.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Stores"
        \.storeId
        "Profiles/Imports"
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Twilio.Memory.ProfileImportCreatedResponse.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Memory.ProfileImportCreatedResponse.coder)),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Stores"
        \.storeId
        "Profiles/Imports"
        \.importId
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.ListQuery.OrderBy?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.ListQuery.OrderBy? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filename: String
        @Named("fileSize")
        public var fileSize: Int64
        @Named("columnMappings")
        public var columnMappings: [Twilio.Memory.ColumnMappingItem]

        public init(filename: String, fileSize: Int64, columnMappings: [Twilio.Memory.ColumnMappingItem]) {
            self.filename = filename
            self.fileSize = fileSize
            self.columnMappings = columnMappings
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var imports: [String]?
        public var meta: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.List.Meta?

        public init(imports: [String]? = nil, meta: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.List.Meta? = nil) {
            self.imports = imports
            self.meta = meta
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply {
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

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get.Status
        public var filename: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fileSize")
        public var fileSize: Int64?
        @Named("columnMappings")
        public var columnMappings: [Twilio.Memory.ColumnMappingItem]?
        public var summary: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get.Summary?

        public init(
            status: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get.Status,
            filename: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileSize: Int64? = nil,
            columnMappings: [Twilio.Memory.ColumnMappingItem]? = nil,
            summary: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get.Summary? = nil
        ) {
            self.status = status
            self.filename = filename
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.fileSize = fileSize
            self.columnMappings = columnMappings
            self.summary = summary
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("nextToken")
        public var nextToken: String?
        @Named("previousToken")
        public var previousToken: String?

        public init(key: String? = nil, pageSize: Int64? = nil, nextToken: String? = nil, previousToken: String? = nil) {
            self.key = key
            self.pageSize = pageSize
            self.nextToken = nextToken
            self.previousToken = previousToken
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.CreateHeaders {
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

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case other(String)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var errors: Int64?
        public var warnings: Int64?

        public init(errors: Int64? = nil, warnings: Int64? = nil) {
            self.errors = errors
            self.warnings = warnings
        }
    }
}
