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
import JSON
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V2.Transcripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            func get(
                transcriptSid: String,
                _ query: TwilioIntelligenceContracts.API.V2.Transcripts.Media.Request.GetQuery
            ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.Media.Reply.GetHeaders, Twilio.Intelligence.TranscriptMedia>
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.Media: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V2.Transcripts.Media.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Transcripts"
        \.transcriptSid
        "Media"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V2.Transcripts.Media.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Transcripts.Media.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Intelligence.TranscriptMedia.Codec>>,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Transcripts.Media.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Intelligence.TranscriptMedia.coder)),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.Media {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.Media.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("Redacted")
        public var redacted: Bool?

        public init(redacted: Bool? = nil) {
            self.redacted = redacted
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.Media {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.Media.Reply {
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

extension TwilioIntelligenceContracts.API.V2.Transcripts.Media.Reply.GetHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Transcripts.Media.Reply.GetHeaders {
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
