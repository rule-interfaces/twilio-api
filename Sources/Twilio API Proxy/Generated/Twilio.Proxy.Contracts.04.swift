public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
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
public import Twilio_API_Proxy_Types

extension TwilioProxyContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var interactions: TwilioProxyContracts.API.V1.Services.Sessions.Interactions { get }
            var participants: TwilioProxyContracts.API.V1.Services.Sessions.Participants { get }
            func list(
                serviceSid: String,
                _ query: TwilioProxyContracts.API.V1.Services.Sessions.Request.ListQuery
            ) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.Sessions.Reply.List
            func create(serviceSid: String, _ request: TwilioProxyContracts.API.V1.Services.Sessions.Request.Create) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSession
            func get(serviceSid: String, sessionSid: String) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSession
            func update(
                serviceSid: String,
                sessionSid: String,
                _ request: TwilioProxyContracts.API.V1.Services.Sessions.Request.Update
            ) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.ServiceSession
            func delete(serviceSid: String, sessionSid: String) async throws(Twilio.Proxy.Failure)
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions: HTTP.Interface {}

extension TwilioProxyContracts.API.V1.Services.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Sessions"
        HTTP.Query.form(TwilioProxyContracts.API.V1.Services.Sessions.Request.ListQuery.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Sessions"
        HTTP.Body.form(TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Sessions"
        \.sessionSid
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Sessions"
        \.sessionSid
        HTTP.Body.form(TwilioProxyContracts.API.V1.Services.Sessions.Request.Update.self)
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Sessions"
        \.sessionSid
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions {
    public enum Request {}
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Request {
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

extension TwilioProxyContracts.API.V1.Services.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("DateExpiry")
        public var dateExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Ttl")
        public var ttl: Int64?
        @Named("Mode")
        public var mode: TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.Mode?
        @Named("Status")
        public var status: TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.Status?
        @Named("Participants")
        public var participants: [[String: String]]?

        public init(
            uniqueName: String? = nil,
            dateExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ttl: Int64? = nil,
            mode: TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.Mode? = nil,
            status: TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.Status? = nil,
            participants: [[String: String]]? = nil
        ) {
            self.uniqueName = uniqueName
            self.dateExpiry = dateExpiry
            self.ttl = ttl
            self.mode = mode
            self.status = status
            self.participants = participants
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("DateExpiry")
        public var dateExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Ttl")
        public var ttl: Int64?
        @Named("Status")
        public var status: TwilioProxyContracts.API.V1.Services.Sessions.Request.Update.Status?

        public init(dateExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ttl: Int64? = nil, status: TwilioProxyContracts.API.V1.Services.Sessions.Request.Update.Status? = nil) {
            self.dateExpiry = dateExpiry
            self.ttl = ttl
            self.status = status
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions {
    public enum Reply {}
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var sessions: [Twilio.Proxy.ServiceSession]?
        public var meta: TwilioProxyContracts.API.V1.Services.Sessions.Reply.List.Meta?

        public init(sessions: [Twilio.Proxy.ServiceSession]? = nil, meta: TwilioProxyContracts.API.V1.Services.Sessions.Reply.List.Meta? = nil) {
            self.sessions = sessions
            self.meta = meta
        }
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Reply.List {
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

extension TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.Mode {
    public var description: String { rawValue }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Request.Create.Status {
    public var description: String { rawValue }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Request.Create {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case messageOnly = "message-only"
        case voiceOnly = "voice-only"
        case voiceAndMessage = "voice-and-message"
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case inProgress = "in-progress"
        case closed
        case failed
        case unknown
    }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioProxyContracts.API.V1.Services.Sessions.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case inProgress = "in-progress"
        case closed
        case failed
        case unknown
    }
}
