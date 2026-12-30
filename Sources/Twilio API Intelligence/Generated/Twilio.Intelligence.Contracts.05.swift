public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V2.Transcripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OperatorResults: OperatorResults.Interface, Sendable {
        public protocol Interface {
            var encrypted: TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted { get }
            func list(
                transcriptSid: String,
                _ query: TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request.ListQuery
            ) async throws(Twilio.Intelligence.Failure)
                -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.List>
            func get(
                transcriptSid: String,
                operatorSid: String,
                _ query: TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request.GetQuery
            ) async throws(Twilio.Intelligence.Failure)
                -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.GetHeaders, Twilio.Intelligence.TranscriptOperatorResult>
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Transcripts"
        \.transcriptSid
        "OperatorResults"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.List.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.List.coder)
            ),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/Transcripts/{}/OperatorResults/Encrypted")
        "v2/Transcripts"
        \.transcriptSid
        "OperatorResults"
        \.operatorSid
        HTTP.Query.form(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Intelligence.TranscriptOperatorResult.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Twilio.Intelligence.TranscriptOperatorResult.coder)
            ),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Redacted")
        public var redacted: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(redacted: Bool? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.redacted = redacted
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("Redacted")
        public var redacted: Bool?

        public init(redacted: Bool? = nil) {
            self.redacted = redacted
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var operatorResults: [Twilio.Intelligence.TranscriptOperatorResult]?
        public var meta: TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.List.Meta?

        public init(operatorResults: [Twilio.Intelligence.TranscriptOperatorResult]? = nil, meta: TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.List.Meta? = nil) {
            self.operatorResults = operatorResults
            self.meta = meta
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.ListHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.List {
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

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.GetHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}
