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

extension TwilioMemoryContracts.API.V1.Stores.Profiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traits: Traits.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                profileId: String,
                _ query: TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.ListHeaders, TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.List>
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Stores/{}/Profiles/Imports/{}")
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Traits"
        HTTP.Query.form(TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.List.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.List.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("orderBy")
        public var orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery.OrderBy?
        @Named("traitGroups")
        public var traitGroups: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery.OrderBy? = nil, traitGroups: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.orderBy = orderBy
            self.traitGroups = traitGroups
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var canonicalProfileId: String?

        public init(canonicalProfileId: String? = nil) {
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var traits: [Twilio.Memory.FullTrait]?
        public var meta: TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.List.Meta?

        public init(traits: [Twilio.Memory.FullTrait]? = nil, meta: TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.List.Meta? = nil) {
            self.traits = traits
            self.meta = meta
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.ListHeaders {
    public static var names: [String] { ["Canonical-Profile-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(canonicalProfileId: values.canonicalProfileId)
    }

    public var values: Values { .init(canonicalProfileId: canonicalProfileId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Canonical-Profile-Id")
        public var canonicalProfileId: String?

        public init(canonicalProfileId: String? = nil) {
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.List {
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
