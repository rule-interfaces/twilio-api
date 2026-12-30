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

extension TwilioConversationsContracts1.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ParticipantConversations: ParticipantConversations.Interface, Sendable {
        public protocol Interface {
            func list(
                chatServiceSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.ParticipantConversations.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.ParticipantConversations.Reply.List
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.ParticipantConversations: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.ParticipantConversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "ParticipantConversations"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.ParticipantConversations.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.ParticipantConversations {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.ParticipantConversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Identity")
        public var identity: String?
        @Named("Address")
        public var address: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(identity: String? = nil, address: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.identity = identity
            self.address = address
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.ParticipantConversations {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.ParticipantConversations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var conversations: [Twilio.Conversations.V1ServiceParticipantConversation]?
        public var meta: TwilioConversationsContracts1.V1.Services.ParticipantConversations.Reply.List.Meta?

        public init(conversations: [Twilio.Conversations.V1ServiceParticipantConversation]? = nil, meta: TwilioConversationsContracts1.V1.Services.ParticipantConversations.Reply.List.Meta? = nil) {
            self.conversations = conversations
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.ParticipantConversations.Reply.List {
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
