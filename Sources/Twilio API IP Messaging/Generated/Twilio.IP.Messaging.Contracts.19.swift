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
public import Twilio_API_IP_Messaging_Types

extension TwilioIPMessagingContracts.API.V2.Services.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                userSid: String,
                _ query: TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.ListQuery
            ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Reply.List
            func get(serviceSid: String, userSid: String, channelSid: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceUserChannel
            func update(
                serviceSid: String,
                userSid: String,
                channelSid: String,
                _ request: TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.Update
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceUserChannel
            func delete(serviceSid: String, userSid: String, channelSid: String) async throws(Twilio.IP.Messaging.Failure)
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels: HTTP.Interface {}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Users"
        \.userSid
        "Channels"
        HTTP.Query.form(TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.ListQuery.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Users"
        \.userSid
        "Channels"
        \.channelSid
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Users"
        \.userSid
        "Channels"
        \.channelSid
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.Update.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "Users"
        \.userSid
        "Channels"
        \.channelSid
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels {
    public enum Request {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request {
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

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("NotificationLevel")
        public var notificationLevel: TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.Update.NotificationLevel?
        @Named("LastConsumedMessageIndex")
        public var lastConsumedMessageIndex: Int64?
        @Named("LastConsumptionTimestamp")
        public var lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            notificationLevel: TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.Update.NotificationLevel? = nil,
            lastConsumedMessageIndex: Int64? = nil,
            lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.notificationLevel = notificationLevel
            self.lastConsumedMessageIndex = lastConsumedMessageIndex
            self.lastConsumptionTimestamp = lastConsumptionTimestamp
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels {
    public enum Reply {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var channels: [Twilio.IP.Messaging.V2ServiceUserChannel]?
        public var meta: TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Reply.List.Meta?

        public init(channels: [Twilio.IP.Messaging.V2ServiceUserChannel]? = nil, meta: TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Reply.List.Meta? = nil) {
            self.channels = channels
            self.meta = meta
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Reply.List {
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

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.Update.NotificationLevel {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.Update {
    public enum NotificationLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case muted
    }
}
