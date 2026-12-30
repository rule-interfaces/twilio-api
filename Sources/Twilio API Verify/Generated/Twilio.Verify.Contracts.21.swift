public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            var summary: TwilioVerifyContracts.API.V2.Attempts.Summary { get }
            func list(_ query: TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Attempts.Reply.List
            func get(sid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.VerificationAttempt
        }
    }
}

extension TwilioVerifyContracts.API.V2.Attempts: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Attempts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Attempts"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Attempts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/Attempts/Summary")
        "v2/Attempts"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Attempts {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Attempts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("DateCreatedAfter")
        public var dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreatedBefore")
        public var dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ChannelData.To")
        public var channelDataTo: String?
        @Named("Country")
        public var country: String?
        @Named("Channel")
        public var channel: TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.Channel?
        @Named("VerifyServiceSid")
        public var verifyServiceSid: String?
        @Named("VerificationSid")
        public var verificationSid: String?
        @Named("Status")
        public var status: TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.Status?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            channelDataTo: String? = nil,
            country: String? = nil,
            channel: TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.Channel? = nil,
            verifyServiceSid: String? = nil,
            verificationSid: String? = nil,
            status: TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.Status? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.dateCreatedAfter = dateCreatedAfter
            self.dateCreatedBefore = dateCreatedBefore
            self.channelDataTo = channelDataTo
            self.country = country
            self.channel = channel
            self.verifyServiceSid = verifyServiceSid
            self.verificationSid = verificationSid
            self.status = status
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVerifyContracts.API.V2.Attempts {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var attempts: [Twilio.Verify.VerificationAttempt]?
        public var meta: TwilioVerifyContracts.API.V2.Attempts.Reply.List.Meta?

        public init(attempts: [Twilio.Verify.VerificationAttempt]? = nil, meta: TwilioVerifyContracts.API.V2.Attempts.Reply.List.Meta? = nil) {
            self.attempts = attempts
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.Channel {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery {
    public enum Channel: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case sms
        case call
        case email
        case whatsapp
        case rbm
    }
}

extension TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case converted
        case unconverted
    }
}

extension TwilioVerifyContracts.API.V2.Attempts.Reply.List {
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
