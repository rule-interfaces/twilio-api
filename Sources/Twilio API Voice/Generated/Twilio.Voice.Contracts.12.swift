public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Voice_Types

extension TwilioVoiceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SourceIpMappings: SourceIpMappings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioVoiceContracts.API.V1.SourceIpMappings.Request.ListQuery) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.SourceIpMappings.Reply.List
            func create(_ request: TwilioVoiceContracts.API.V1.SourceIpMappings.Request.Create) async throws(Twilio.Voice.Failure) -> Twilio.Voice.SourceIpMapping
            func get(sid: String) async throws(Twilio.Voice.Failure) -> Twilio.Voice.SourceIpMapping
            func update(sid: String, _ request: TwilioVoiceContracts.API.V1.SourceIpMappings.Request.Update) async throws(Twilio.Voice.Failure) -> Twilio.Voice.SourceIpMapping
            func delete(sid: String) async throws(Twilio.Voice.Failure)
        }
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/SourceIpMappings"
        HTTP.Query.form(TwilioVoiceContracts.API.V1.SourceIpMappings.Request.ListQuery.self)
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SourceIpMappings"
        HTTP.Body.form(TwilioVoiceContracts.API.V1.SourceIpMappings.Request.Create.self)
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/SourceIpMappings"
        \.sid
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SourceIpMappings"
        \.sid
        HTTP.Body.form(TwilioVoiceContracts.API.V1.SourceIpMappings.Request.Update.self)
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/SourceIpMappings"
        \.sid
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings {
    public enum Request {}
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("IpRecordSid")
        public var ipRecordSid: String
        @Named("SipDomainSid")
        public var sipDomainSid: String

        public init(ipRecordSid: String, sipDomainSid: String) {
            self.ipRecordSid = ipRecordSid
            self.sipDomainSid = sipDomainSid
        }
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("SipDomainSid")
        public var sipDomainSid: String

        public init(sipDomainSid: String) {
            self.sipDomainSid = sipDomainSid
        }
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings {
    public enum Reply {}
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var sourceIpMappings: [Twilio.Voice.SourceIpMapping]?
        public var meta: TwilioVoiceContracts.API.V1.SourceIpMappings.Reply.List.Meta?

        public init(sourceIpMappings: [Twilio.Voice.SourceIpMapping]? = nil, meta: TwilioVoiceContracts.API.V1.SourceIpMappings.Reply.List.Meta? = nil) {
            self.sourceIpMappings = sourceIpMappings
            self.meta = meta
        }
    }
}

extension TwilioVoiceContracts.API.V1.SourceIpMappings.Reply.List {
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
