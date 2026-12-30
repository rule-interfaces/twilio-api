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

extension TwilioMemoryContracts.API.V1.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            var lookup: TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup { get }
            var identifiers: TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers { get }
            var observations: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations { get }
            var conversationSummaries: TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries { get }
            var bulk: TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk { get }
            var traits: TwilioMemoryContracts.API.V1.Stores.Profiles.Traits { get }
            var imports: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports { get }
            func get(
                storeId: String,
                profileId: String,
                _ query: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.GetQuery
            ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.GetHeaders, Twilio.Memory.Profile>
            func update(
                storeId: String,
                profileId: String,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Update
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.Update
            func delete(storeId: String, profileId: String) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.Delete
            func recall(
                storeId: String,
                profileId: String,
                _ headers: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Recall
            ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders, Twilio.Memory.MemoryRetrievalResponse>
            func list(
                storeId: String,
                _ query: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.ListQuery
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.List
            func create(
                storeId: String,
                _ request: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Create
            ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.Create
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Stores/{}/Profiles/Imports")
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        HTTP.Query.form(TwilioMemoryContracts.API.V1.Stores.Profiles.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Memory.Profile.Codec>>,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Memory.Profile.coder)), or: Twilio.Memory.Failure.refusal)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Update.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Recall: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Recall"
        HTTP.Header.record(TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.self)
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Recall.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders>, HTTP.Reply.JSON<Twilio.Memory.MemoryRetrievalResponse.Codec>>,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders.self), HTTP.Reply.JSON(Twilio.Memory.MemoryRetrievalResponse.coder)),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Stores"
        \.storeId
        "Profiles"
        HTTP.Query.form(TwilioMemoryContracts.API.V1.Stores.Profiles.Request.ListQuery.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Stores"
        \.storeId
        "Profiles"
        HTTP.Body.json(TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Create.self)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("traitGroups")
        public var traitGroups: String?

        public init(traitGroups: String? = nil) {
            self.traitGroups = traitGroups
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var traits: [String: [String: JSON]]?

        public init(traits: [String: [String: JSON]]? = nil) {
            self.traits = traits
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request {
    public struct RecallHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptEncoding: String?
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.Values.ContentEncoding?

        public init(acceptEncoding: String? = nil, contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.Values.ContentEncoding? = nil) {
            self.acceptEncoding = acceptEncoding
            self.contentEncoding = contentEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recall: Hashable, Sendable, JSON.Coded {
        @Named("conversationId")
        public var conversationId: String?
        public var query: String?
        @Named("beginDate")
        public var beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("communicationsLimit")
        public var communicationsLimit: Int64?
        @Named("observationsLimit")
        public var observationsLimit: Int64?
        @Named("summariesLimit")
        public var summariesLimit: Int64?
        @Named("relevanceThreshold")
        public var relevanceThreshold: Double?

        public init(
            conversationId: String? = nil,
            query: String? = nil,
            beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            communicationsLimit: Int64? = nil,
            observationsLimit: Int64? = nil,
            summariesLimit: Int64? = nil,
            relevanceThreshold: Double? = nil
        ) {
            self.conversationId = conversationId
            self.query = query
            self.beginDate = beginDate
            self.endDate = endDate
            self.communicationsLimit = communicationsLimit
            self.observationsLimit = observationsLimit
            self.summariesLimit = summariesLimit
            self.relevanceThreshold = relevanceThreshold
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.ListQuery.OrderBy?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.ListQuery.OrderBy? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var traits: [String: [String: JSON]]?

        public init(traits: [String: [String: JSON]]? = nil) {
            self.traits = traits
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var canonicalProfileId: String?

        public init(canonicalProfileId: String? = nil) {
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply {
    public struct RecallHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders.Values.ContentEncoding?
        public var canonicalProfileId: String?

        public init(contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders.Values.ContentEncoding? = nil, canonicalProfileId: String? = nil) {
            self.contentEncoding = contentEncoding
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var profiles: [String]?
        public var meta: Twilio.Memory.IdentityProfilesMeta?

        public init(profiles: [String]? = nil, meta: Twilio.Memory.IdentityProfilesMeta? = nil) {
            self.profiles = profiles
            self.meta = meta
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var message: String

        public init(id: String, message: String) {
            self.id = id
            self.message = message
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.GetHeaders {
    public static var names: [String] { ["Canonical-Profile-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(canonicalProfileId: values.canonicalProfileId)
    }

    public var values: Values { .init(canonicalProfileId: canonicalProfileId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Canonical-Profile-Id")
        public var canonicalProfileId: String?

        public init(canonicalProfileId: String? = nil) {
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case gzip
        case deflate
        case br
        case compress
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders {
    public static var names: [String] { ["Accept-Encoding", "Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptEncoding: values.acceptEncoding, contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(acceptEncoding: acceptEncoding, contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Encoding")
        public var acceptEncoding: String?
        @Named("Content-Encoding")
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.Values.ContentEncoding?

        public init(acceptEncoding: String? = nil, contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.Values.ContentEncoding? = nil) {
            self.acceptEncoding = acceptEncoding
            self.contentEncoding = contentEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders.Values.ContentEncoding {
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

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders.Values {
    public enum ContentEncoding: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case deflate
        case br
        case compress
        case other(String)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders {
    public static var names: [String] { ["Content-Encoding", "Canonical-Profile-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding, canonicalProfileId: values.canonicalProfileId)
    }

    public var values: Values { .init(contentEncoding: contentEncoding, canonicalProfileId: canonicalProfileId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders.Values.ContentEncoding?
        @Named("Canonical-Profile-Id")
        public var canonicalProfileId: String?

        public init(contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders.Values.ContentEncoding? = nil, canonicalProfileId: String? = nil) {
            self.contentEncoding = contentEncoding
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}
