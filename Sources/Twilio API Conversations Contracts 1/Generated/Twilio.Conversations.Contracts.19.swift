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
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1.Services.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Participants: Participants.Interface, Sendable {
        public protocol Interface {
            func list(
                chatServiceSid: String,
                conversationSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Participants.Reply.List
            func create(
                chatServiceSid: String,
                conversationSid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders,
                _ request: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationParticipant
            func get(chatServiceSid: String, conversationSid: String, sid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationParticipant
            func update(
                chatServiceSid: String,
                conversationSid: String,
                sid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders,
                _ request: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationParticipant
            func delete(
                chatServiceSid: String,
                conversationSid: String,
                sid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders
            ) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Participants"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Participants"
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.Create.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Participants"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Participants"
        \.sid
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Participants"
        \.sid
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request {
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

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Identity")
        public var identity: String?
        @Named("MessagingBinding.Address")
        public var messagingBindingAddress: String?
        @Named("MessagingBinding.ProxyAddress")
        public var messagingBindingProxyAddress: String?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Attributes")
        public var attributes: String?
        @Named("MessagingBinding.ProjectedAddress")
        public var messagingBindingProjectedAddress: String?
        @Named("RoleSid")
        public var roleSid: String?

        public init(
            identity: String? = nil,
            messagingBindingAddress: String? = nil,
            messagingBindingProxyAddress: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attributes: String? = nil,
            messagingBindingProjectedAddress: String? = nil,
            roleSid: String? = nil
        ) {
            self.identity = identity
            self.messagingBindingAddress = messagingBindingAddress
            self.messagingBindingProxyAddress = messagingBindingProxyAddress
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.attributes = attributes
            self.messagingBindingProjectedAddress = messagingBindingProjectedAddress
            self.roleSid = roleSid
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Identity")
        public var identity: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("RoleSid")
        public var roleSid: String?
        @Named("MessagingBinding.ProxyAddress")
        public var messagingBindingProxyAddress: String?
        @Named("MessagingBinding.ProjectedAddress")
        public var messagingBindingProjectedAddress: String?
        @Named("LastReadMessageIndex")
        public var lastReadMessageIndex: Int64?
        @Named("LastReadTimestamp")
        public var lastReadTimestamp: String?

        public init(
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            identity: String? = nil,
            attributes: String? = nil,
            roleSid: String? = nil,
            messagingBindingProxyAddress: String? = nil,
            messagingBindingProjectedAddress: String? = nil,
            lastReadMessageIndex: Int64? = nil,
            lastReadTimestamp: String? = nil
        ) {
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.identity = identity
            self.attributes = attributes
            self.roleSid = roleSid
            self.messagingBindingProxyAddress = messagingBindingProxyAddress
            self.messagingBindingProjectedAddress = messagingBindingProjectedAddress
            self.lastReadMessageIndex = lastReadMessageIndex
            self.lastReadTimestamp = lastReadTimestamp
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var participants: [Twilio.Conversations.V1ServiceConversationParticipant]?
        public var meta: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Reply.List.Meta?

        public init(participants: [Twilio.Conversations.V1ServiceConversationParticipant]? = nil, meta: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Reply.List.Meta? = nil) {
            self.participants = participants
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Reply.List {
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

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}
