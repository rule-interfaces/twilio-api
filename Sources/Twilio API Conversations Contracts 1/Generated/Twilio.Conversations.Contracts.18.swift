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
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var receipts: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts { get }
            func list(
                chatServiceSid: String,
                conversationSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Messages.Reply.List
            func create(
                chatServiceSid: String,
                conversationSid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders,
                _ request: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationMessage
            func get(chatServiceSid: String, conversationSid: String, messageSid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationMessage
            func update(
                chatServiceSid: String,
                conversationSid: String,
                messageSid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders,
                _ request: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationMessage
            func delete(
                chatServiceSid: String,
                conversationSid: String,
                messageSid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders
            ) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Messages"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Messages"
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.Create.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Messages"
        \.messageSid
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Messages"
        \.messageSid
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Messages"
        \.messageSid
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Order")
        public var order: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.ListQuery.Order?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(order: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.ListQuery.Order? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.order = order
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Author")
        public var author: String?
        @Named("Body")
        public var body: String?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Attributes")
        public var attributes: String?
        @Named("MediaSid")
        public var mediaSid: String?
        @Named("ContentSid")
        public var contentSid: String?
        @Named("ContentVariables")
        public var contentVariables: String?
        @Named("Subject")
        public var subject: String?

        public init(
            author: String? = nil,
            body: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attributes: String? = nil,
            mediaSid: String? = nil,
            contentSid: String? = nil,
            contentVariables: String? = nil,
            subject: String? = nil
        ) {
            self.author = author
            self.body = body
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.attributes = attributes
            self.mediaSid = mediaSid
            self.contentSid = contentSid
            self.contentVariables = contentVariables
            self.subject = subject
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Author")
        public var author: String?
        @Named("Body")
        public var body: String?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Attributes")
        public var attributes: String?
        @Named("Subject")
        public var subject: String?

        public init(
            author: String? = nil,
            body: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attributes: String? = nil,
            subject: String? = nil
        ) {
            self.author = author
            self.body = body
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.attributes = attributes
            self.subject = subject
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var messages: [Twilio.Conversations.V1ServiceConversationMessage]?
        public var meta: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Reply.List.Meta?

        public init(messages: [Twilio.Conversations.V1ServiceConversationMessage]? = nil, meta: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Reply.List.Meta? = nil) {
            self.messages = messages
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Reply.List {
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

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}
