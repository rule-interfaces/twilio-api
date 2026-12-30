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
public import Twilio_API_IP_Messaging_Types

extension TwilioIPMessagingContracts.API.V1.Services.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func get(serviceSid: String, channelSid: String, sid: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelInvite
            func delete(serviceSid: String, channelSid: String, sid: String) async throws(Twilio.IP.Messaging.Failure)
            func list(
                serviceSid: String,
                channelSid: String,
                _ query: TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Request.ListQuery
            ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Reply.List
            func create(
                serviceSid: String,
                channelSid: String,
                _ request: TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Request.Create
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelInvite
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites: HTTP.Interface {}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Invites"
        \.sid
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Invites"
        \.sid
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Invites"
        HTTP.Query.form(TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Request.ListQuery.self)
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Invites"
        HTTP.Body.form(TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Request.Create.self)
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites {
    public enum Request {}
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Identity")
        public var identity: [String]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(identity: [String]? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.identity = identity
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Identity")
        public var identity: String
        @Named("RoleSid")
        public var roleSid: String?

        public init(identity: String, roleSid: String? = nil) {
            self.identity = identity
            self.roleSid = roleSid
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites {
    public enum Reply {}
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var invites: [Twilio.IP.Messaging.V1ServiceChannelInvite]?
        public var meta: TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Reply.List.Meta?

        public init(invites: [Twilio.IP.Messaging.V1ServiceChannelInvite]? = nil, meta: TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Reply.List.Meta? = nil) {
            self.invites = invites
            self.meta = meta
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Reply.List {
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
