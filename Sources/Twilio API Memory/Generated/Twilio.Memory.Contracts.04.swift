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
    public struct Observations: Observations.Interface, Sendable {
        public protocol Interface {
            var revisions: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions { get }
            func list(
                storeId: String,
                profileId: String,
                _ query: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery,
                _ headers: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListHeaders
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders, TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.List>
            func create(
                storeId: String,
                profileId: String,
                _ headers: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.Create
            ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders, Twilio.Memory.ObservationCreatedResponse>
            func get(
                storeId: String,
                profileId: String,
                observationId: String
            ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.GetHeaders, Twilio.Memory.ObservationInfo>
            func update(
                storeId: String,
                profileId: String,
                observationId: String,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.Update
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.Update
            func delete(storeId: String, profileId: String, observationId: String) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.Delete
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Stores/{}/Profiles/Imports/{}")
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Observations"
        HTTP.Query.form(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery.self)
        HTTP.Header.record(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.List.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.List.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Observations"
        HTTP.Header.record(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Twilio.Memory.ObservationCreatedResponse.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Memory.ObservationCreatedResponse.coder)),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Observations"
        \.observationId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Memory.ObservationInfo.Codec>>,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Memory.ObservationInfo.coder)),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Observations"
        \.observationId
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.Update.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Observations"
        \.observationId
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery.OrderBy?
        public var source: String?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("conversationId")
        public var conversationId: String?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery.OrderBy? = nil,
            source: String? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            conversationId: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
            self.source = source
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.conversationId = conversationId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptEncoding: String?

        public init(acceptEncoding: String? = nil) {
            self.acceptEncoding = acceptEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptEncoding: String?
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.Values.ContentEncoding?

        public init(acceptEncoding: String? = nil, contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.acceptEncoding = acceptEncoding
            self.contentEncoding = contentEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var observations: [Twilio.Memory.ObservationCreateRequest]

        public init(observations: [Twilio.Memory.ObservationCreateRequest]) {
            self.observations = observations
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var content: String?
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: String?
        @Named("conversationIds")
        public var conversationIds: [String]?

        public init(content: String? = nil, occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, source: String? = nil, conversationIds: [String]? = nil) {
            self.content = content
            self.occurredAt = occurredAt
            self.source = source
            self.conversationIds = conversationIds
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders.Values.ContentEncoding?
        public var canonicalProfileId: String?

        public init(contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders.Values.ContentEncoding? = nil, canonicalProfileId: String? = nil) {
            self.contentEncoding = contentEncoding
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var observations: [Twilio.Memory.ObservationInfo]?
        public var meta: Twilio.Memory.ObservationsMeta?

        public init(observations: [Twilio.Memory.ObservationInfo]? = nil, meta: Twilio.Memory.ObservationsMeta? = nil) {
            self.observations = observations
            self.meta = meta
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var canonicalProfileId: String?

        public init(canonicalProfileId: String? = nil) {
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListHeaders {
    public static var names: [String] { ["Accept-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptEncoding: values.acceptEncoding)
    }

    public var values: Values { .init(acceptEncoding: acceptEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Encoding")
        public var acceptEncoding: String?

        public init(acceptEncoding: String? = nil) {
            self.acceptEncoding = acceptEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders.Values.ContentEncoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "deflate": .deflate
            case "br": .br
            case "compress": .compress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .deflate: "deflate"
        case .br: "br"
        case .compress: "compress"
        case .other(let value): value
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders.Values {
    public enum ContentEncoding: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case deflate
        case br
        case compress
        case other(String)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders {
    public static var names: [String] { ["Content-Encoding", "Canonical-Profile-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding, canonicalProfileId: values.canonicalProfileId)
    }

    public var values: Values { .init(contentEncoding: contentEncoding, canonicalProfileId: canonicalProfileId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders.Values.ContentEncoding?
        @Named("Canonical-Profile-Id")
        public var canonicalProfileId: String?

        public init(contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders.Values.ContentEncoding? = nil, canonicalProfileId: String? = nil) {
            self.contentEncoding = contentEncoding
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case gzip
        case deflate
        case br
        case compress
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders {
    public static var names: [String] { ["Accept-Encoding", "Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptEncoding: values.acceptEncoding, contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(acceptEncoding: acceptEncoding, contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Encoding")
        public var acceptEncoding: String?
        @Named("Content-Encoding")
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.Values.ContentEncoding?

        public init(acceptEncoding: String? = nil, contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.acceptEncoding = acceptEncoding
            self.contentEncoding = contentEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders.Values.ContentEncoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "deflate": .deflate
            case "br": .br
            case "compress": .compress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .deflate: "deflate"
        case .br: "br"
        case .compress: "compress"
        case .other(let value): value
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders.Values {
    public enum ContentEncoding: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case deflate
        case br
        case compress
        case other(String)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.GetHeaders {
    public static var names: [String] { ["Canonical-Profile-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(canonicalProfileId: values.canonicalProfileId)
    }

    public var values: Values { .init(canonicalProfileId: canonicalProfileId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Canonical-Profile-Id")
        public var canonicalProfileId: String?

        public init(canonicalProfileId: String? = nil) {
            self.canonicalProfileId = canonicalProfileId
        }
    }
}
