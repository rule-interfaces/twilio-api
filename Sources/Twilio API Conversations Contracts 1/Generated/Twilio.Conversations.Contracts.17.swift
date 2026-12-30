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
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Receipts: Receipts.Interface, Sendable {
        public protocol Interface {
            func get(
                chatServiceSid: String,
                conversationSid: String,
                messageSid: String,
                sid: String
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationMessageReceipt
            func list(
                chatServiceSid: String,
                conversationSid: String,
                messageSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Reply.List
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Messages"
        \.messageSid
        "Receipts"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Conversations"
        \.conversationSid
        "Messages"
        \.messageSid
        "Receipts"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Request {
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

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var deliveryReceipts: [Twilio.Conversations.V1ServiceConversationMessageReceipt]?
        public var meta: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Reply.List.Meta?

        public init(
            deliveryReceipts: [Twilio.Conversations.V1ServiceConversationMessageReceipt]? = nil,
            meta: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Reply.List.Meta? = nil
        ) {
            self.deliveryReceipts = deliveryReceipts
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Reply.List {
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
