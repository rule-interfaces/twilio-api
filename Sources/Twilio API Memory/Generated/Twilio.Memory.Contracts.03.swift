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

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revisions: Revisions.Interface, Sendable {
        public protocol Interface {
            func list(
                storeId: String,
                profileId: String,
                observationId: String,
                _ query: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListQuery,
                _ headers: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListHeaders
            ) async throws(Twilio.Memory.Failure)
                -> HTTP.Reply.Message<
                    TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders,
                    TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.List
                >
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Stores"
        \.storeId
        "Profiles"
        \.profileId
        "Observations"
        \.observationId
        "Revisions"
        HTTP.Query.form(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListQuery.self)
        HTTP.Header.record(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.List.Codec>
            >,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.List.coder)
            ),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions {
    public enum Request {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptEncoding: String?

        public init(acceptEncoding: String? = nil) {
            self.acceptEncoding = acceptEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders.Values.ContentEncoding?
        public var canonicalProfileId: String?

        public init(contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders.Values.ContentEncoding? = nil, canonicalProfileId: String? = nil) {
            self.contentEncoding = contentEncoding
            self.canonicalProfileId = canonicalProfileId
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var revisions: [Twilio.Memory.ObservationInfo]?
        public var meta: Twilio.Memory.ObservationsMeta?

        public init(revisions: [Twilio.Memory.ObservationInfo]? = nil, meta: Twilio.Memory.ObservationsMeta? = nil) {
            self.revisions = revisions
            self.meta = meta
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListHeaders {
    public static var names: [String] { ["Accept-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptEncoding: values.acceptEncoding)
    }

    public var values: Values { .init(acceptEncoding: acceptEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Encoding")
        public var acceptEncoding: String?

        public init(acceptEncoding: String? = nil) {
            self.acceptEncoding = acceptEncoding
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders.Values.ContentEncoding {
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

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders.Values {
    public enum ContentEncoding: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case deflate
        case br
        case compress
        case other(String)
    }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders {
    public static var names: [String] { ["Content-Encoding", "Canonical-Profile-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding, canonicalProfileId: values.canonicalProfileId)
    }

    public var values: Values { .init(contentEncoding: contentEncoding, canonicalProfileId: canonicalProfileId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders.Values.ContentEncoding?
        @Named("Canonical-Profile-Id")
        public var canonicalProfileId: String?

        public init(contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders.Values.ContentEncoding? = nil, canonicalProfileId: String? = nil) {
            self.contentEncoding = contentEncoding
            self.canonicalProfileId = canonicalProfileId
        }
    }
}
