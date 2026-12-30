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
public import Twilio_API_Proxy_Types

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessageInteractions: MessageInteractions.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                sessionSid: String,
                participantSid: String,
                _ query: TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Request.ListQuery
            ) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Reply.List
            func create(
                serviceSid: String,
                sessionSid: String,
                participantSid: String,
                _ request: TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Request.Create
            ) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSessionParticipantMessageInteraction
            func get(serviceSid: String, sessionSid: String, participantSid: String, sid: String) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSessionParticipantMessageInteraction
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions: HTTP.Interface {}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Sessions"
        \.sessionSid
        "Participants"
        \.participantSid
        "MessageInteractions"
        HTTP.Query.form(TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Request.ListQuery.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Sessions"
        \.sessionSid
        "Participants"
        \.participantSid
        "MessageInteractions"
        HTTP.Body.form(TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Request.Create.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Sessions"
        \.sessionSid
        "Participants"
        \.participantSid
        "MessageInteractions"
        \.sid
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions {
    public enum Request {}
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Request {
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

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Body")
        public var body: String?
        @Named("MediaUrl")
        public var mediaUrl: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?

        public init(body: String? = nil, mediaUrl: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil) {
            self.body = body
            self.mediaUrl = mediaUrl
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions {
    public enum Reply {}
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var interactions: [Twilio.Proxy.ServiceSessionParticipantMessageInteraction]?
        public var meta: TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Reply.List.Meta?

        public init(
            interactions: [Twilio.Proxy.ServiceSessionParticipantMessageInteraction]? = nil,
            meta: TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Reply.List.Meta? = nil
        ) {
            self.interactions = interactions
            self.meta = meta
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Reply.List {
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
