public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Services.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Challenges: Challenges.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                identity: String,
                _ query: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.List
            func create(
                serviceSid: String,
                identity: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.Create
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityChallenge
            func createNotification(
                serviceSid: String,
                identity: String,
                challengeSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.CreateNotification
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityChallengeNotification
            func get(
                serviceSid: String,
                identity: String,
                challengeSid: String
            ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.GetHeaders, Twilio.Verify.ServiceEntityChallenge>
            func update(
                serviceSid: String,
                identity: String,
                challengeSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.Update
            ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.UpdateHeaders, Twilio.Verify.ServiceEntityChallenge>
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Challenges"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Challenges"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.CreateNotification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Challenges"
        \.challengeSid
        "Notifications"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.CreateNotification.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Challenges"
        \.challengeSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Verify.ServiceEntityChallenge.Codec>
            >,
            Twilio.Verify.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Verify.ServiceEntityChallenge.coder)),
            or: Twilio.Verify.Failure.refusal
        )
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Entities"
        \.identity
        "Challenges"
        \.challengeSid
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Twilio.Verify.ServiceEntityChallenge.Codec>
            >,
            Twilio.Verify.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Verify.ServiceEntityChallenge.coder)),
            or: Twilio.Verify.Failure.refusal
        )
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("FactorSid")
        public var factorSid: String?
        @Named("Status")
        public var status: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.Status?
        @Named("Order")
        public var order: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.Order?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            factorSid: String? = nil,
            status: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.Status? = nil,
            order: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.Order? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.factorSid = factorSid
            self.status = status
            self.order = order
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("FactorSid")
        public var factorSid: String
        @Named("ExpirationDate")
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Details.Message")
        public var detailsMessage: String?
        @Named("Details.Fields")
        public var detailsFields: [[String: String]]?
        @Named("HiddenDetails")
        public var hiddenDetails: [String: String]?
        @Named("AuthPayload")
        public var authPayload: String?

        public init(
            factorSid: String,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            detailsMessage: String? = nil,
            detailsFields: [[String: String]]? = nil,
            hiddenDetails: [String: String]? = nil,
            authPayload: String? = nil
        ) {
            self.factorSid = factorSid
            self.expirationDate = expirationDate
            self.detailsMessage = detailsMessage
            self.detailsFields = detailsFields
            self.hiddenDetails = hiddenDetails
            self.authPayload = authPayload
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateNotification: Hashable, Sendable, Form::Form.Coded {
        @Named("Ttl")
        public var ttl: Int64?

        public init(ttl: Int64? = nil) {
            self.ttl = ttl
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("AuthPayload")
        public var authPayload: String?
        @Named("Metadata")
        public var metadata: [String: String]?

        public init(authPayload: String? = nil, metadata: [String: String]? = nil) {
            self.authPayload = authPayload
            self.metadata = metadata
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var challenges: [Twilio.Verify.ServiceEntityChallenge]?
        public var meta: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.List.Meta?

        public init(challenges: [Twilio.Verify.ServiceEntityChallenge]? = nil, meta: TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.List.Meta? = nil) {
            self.challenges = challenges
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var twilioVerifySignatureFields: String?

        public init(twilioVerifySignatureFields: String? = nil) {
            self.twilioVerifySignatureFields = twilioVerifySignatureFields
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var twilioVerifyChallengeSignature: String?

        public init(twilioVerifyChallengeSignature: String? = nil) {
            self.twilioVerifyChallengeSignature = twilioVerifyChallengeSignature
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case pending
        case expired
        case approved
        case denied
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.List {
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

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.GetHeaders {
    public static var names: [String] { ["Twilio-Verify-Signature-Fields"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(twilioVerifySignatureFields: values.twilioVerifySignatureFields)
    }

    public var values: Values { .init(twilioVerifySignatureFields: twilioVerifySignatureFields) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.GetHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Twilio-Verify-Signature-Fields")
        public var twilioVerifySignatureFields: String?

        public init(twilioVerifySignatureFields: String? = nil) {
            self.twilioVerifySignatureFields = twilioVerifySignatureFields
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.UpdateHeaders {
    public static var names: [String] { ["Twilio-Verify-Challenge-Signature"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(twilioVerifyChallengeSignature: values.twilioVerifyChallengeSignature)
    }

    public var values: Values { .init(twilioVerifyChallengeSignature: twilioVerifyChallengeSignature) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Reply.UpdateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Twilio-Verify-Challenge-Signature")
        public var twilioVerifyChallengeSignature: String?

        public init(twilioVerifyChallengeSignature: String? = nil) {
            self.twilioVerifyChallengeSignature = twilioVerifyChallengeSignature
        }
    }
}
