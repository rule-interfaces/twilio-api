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

extension TwilioConversationsContracts1.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var messages: TwilioConversationsContracts1.V1.Services.Conversations.Messages { get }
            var participants: TwilioConversationsContracts1.V1.Services.Conversations.Participants { get }
            var webhooks: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks { get }
            func list(
                chatServiceSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.Conversations.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Reply.List
            func create(
                chatServiceSid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders,
                _ request: TwilioConversationsContracts1.V1.Services.Conversations.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversation
            func get(chatServiceSid: String, conversationSid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversation
            func update(
                chatServiceSid: String,
                conversationSid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders,
                _ request: TwilioConversationsContracts1.V1.Services.Conversations.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversation
            func delete(
                chatServiceSid: String,
                conversationSid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders
            ) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Conversations.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Conversations.Request.Create.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Conversations.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("StartDate")
        public var startDate: String?
        @Named("EndDate")
        public var endDate: String?
        @Named("State")
        public var state: TwilioConversationsContracts1.V1.Services.Conversations.Request.ListQuery.State?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            state: TwilioConversationsContracts1.V1.Services.Conversations.Request.ListQuery.State? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.state = state
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("State")
        public var state: TwilioConversationsContracts1.V1.Services.Conversations.Request.Create.State?
        @Named("Timers.Inactive")
        public var timersInactive: String?
        @Named("Timers.Closed")
        public var timersClosed: String?
        @Named("Bindings.Email.Address")
        public var bindingsEmailAddress: String?
        @Named("Bindings.Email.Name")
        public var bindingsEmailName: String?

        public init(
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            attributes: String? = nil,
            messagingServiceSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: TwilioConversationsContracts1.V1.Services.Conversations.Request.Create.State? = nil,
            timersInactive: String? = nil,
            timersClosed: String? = nil,
            bindingsEmailAddress: String? = nil,
            bindingsEmailName: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.attributes = attributes
            self.messagingServiceSid = messagingServiceSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.state = state
            self.timersInactive = timersInactive
            self.timersClosed = timersClosed
            self.bindingsEmailAddress = bindingsEmailAddress
            self.bindingsEmailName = bindingsEmailName
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Attributes")
        public var attributes: String?
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String?
        @Named("State")
        public var state: TwilioConversationsContracts1.V1.Services.Conversations.Request.Update.State?
        @Named("Timers.Inactive")
        public var timersInactive: String?
        @Named("Timers.Closed")
        public var timersClosed: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Bindings.Email.Address")
        public var bindingsEmailAddress: String?
        @Named("Bindings.Email.Name")
        public var bindingsEmailName: String?

        public init(
            friendlyName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attributes: String? = nil,
            messagingServiceSid: String? = nil,
            state: TwilioConversationsContracts1.V1.Services.Conversations.Request.Update.State? = nil,
            timersInactive: String? = nil,
            timersClosed: String? = nil,
            uniqueName: String? = nil,
            bindingsEmailAddress: String? = nil,
            bindingsEmailName: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.attributes = attributes
            self.messagingServiceSid = messagingServiceSid
            self.state = state
            self.timersInactive = timersInactive
            self.timersClosed = timersClosed
            self.uniqueName = uniqueName
            self.bindingsEmailAddress = bindingsEmailAddress
            self.bindingsEmailName = bindingsEmailName
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var conversations: [Twilio.Conversations.V1ServiceConversation]?
        public var meta: TwilioConversationsContracts1.V1.Services.Conversations.Reply.List.Meta?

        public init(conversations: [Twilio.Conversations.V1ServiceConversation]? = nil, meta: TwilioConversationsContracts1.V1.Services.Conversations.Reply.List.Meta? = nil) {
            self.conversations = conversations
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inactive
        case active
        case closed
        case initializing
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Reply.List {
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

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.Create.State {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.Create {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inactive
        case active
        case closed
        case initializing
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.Update.State {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.Update {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inactive
        case active
        case closed
        case initializing
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}
