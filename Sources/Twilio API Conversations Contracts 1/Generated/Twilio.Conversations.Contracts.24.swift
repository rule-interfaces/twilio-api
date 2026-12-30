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
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1.Services.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            func get(chatServiceSid: String, userSid: String, conversationSid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceUserConversation
            func update(
                chatServiceSid: String,
                userSid: String,
                conversationSid: String,
                _ request: TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceUserConversation
            func delete(chatServiceSid: String, userSid: String, conversationSid: String) async throws(Twilio.Conversations.Failure)
            func list(
                chatServiceSid: String,
                userSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Users.Conversations.Reply.List
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Users"
        \.userSid
        "Conversations"
        \.conversationSid
    }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Users"
        \.userSid
        "Conversations"
        \.conversationSid
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.chatServiceSid
        "Users"
        \.userSid
        "Conversations"
        \.conversationSid
    }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Users"
        \.userSid
        "Conversations"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("NotificationLevel")
        public var notificationLevel: TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.Update.NotificationLevel?
        @Named("LastReadTimestamp")
        public var lastReadTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("LastReadMessageIndex")
        public var lastReadMessageIndex: Int64?

        public init(
            notificationLevel: TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.Update.NotificationLevel? = nil,
            lastReadTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastReadMessageIndex: Int64? = nil
        ) {
            self.notificationLevel = notificationLevel
            self.lastReadTimestamp = lastReadTimestamp
            self.lastReadMessageIndex = lastReadMessageIndex
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Request {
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

extension TwilioConversationsContracts1.V1.Services.Users.Conversations {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var conversations: [Twilio.Conversations.V1ServiceUserConversation]?
        public var meta: TwilioConversationsContracts1.V1.Services.Users.Conversations.Reply.List.Meta?

        public init(conversations: [Twilio.Conversations.V1ServiceUserConversation]? = nil, meta: TwilioConversationsContracts1.V1.Services.Users.Conversations.Reply.List.Meta? = nil) {
            self.conversations = conversations
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.Update.NotificationLevel {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.Update {
    public enum NotificationLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case muted
    }
}

extension TwilioConversationsContracts1.V1.Services.Users.Conversations.Reply.List {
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
