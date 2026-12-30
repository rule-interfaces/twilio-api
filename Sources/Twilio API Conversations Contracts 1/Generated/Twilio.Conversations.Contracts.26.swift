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
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var bindings: TwilioConversationsContracts1.V1.Services.Bindings { get }
            var configuration: TwilioConversationsContracts1.V1.Services.Configuration { get }
            var conversations: TwilioConversationsContracts1.V1.Services.Conversations { get }
            var participantConversations: TwilioConversationsContracts1.V1.Services.ParticipantConversations { get }
            var roles: TwilioConversationsContracts1.V1.Services.Roles { get }
            var users: TwilioConversationsContracts1.V1.Services.Users { get }
            func list(_ query: TwilioConversationsContracts1.V1.Services.Request.ListQuery) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Reply.List
            func create(_ request: TwilioConversationsContracts1.V1.Services.Request.Create) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Service
            func createConversationWithParticipant(
                chatServiceSid: String,
                _ headers: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders,
                _ request: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant
            ) async throws(Twilio.Conversations.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Conversations.V1ServiceConversationWithParticipants>
            func get(chatServiceSid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Service
            func delete(chatServiceSid: String) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts1.V1.Services: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Request.Create.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.CreateConversationWithParticipant: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "ConversationWithParticipants"
        HTTP.Header.record(TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.self)
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Conversations.V1ServiceConversationWithParticipants.Codec>>, Twilio.Conversations.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Conversations.V1ServiceConversationWithParticipants.coder)), or: Twilio.Conversations.Failure.refusal)
    }
}

extension TwilioConversationsContracts1.V1.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
    }
}

extension TwilioConversationsContracts1.V1.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.chatServiceSid
    }
}

extension TwilioConversationsContracts1.V1.Services {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Request {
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

extension TwilioConversationsContracts1.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Request {
    public struct CreateConversationWithParticipantHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateConversationWithParticipant: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("State")
        public var state: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant.State?
        @Named("Timers.Inactive")
        public var timersInactive: String?
        @Named("Timers.Closed")
        public var timersClosed: String?
        @Named("Bindings.Email.Address")
        public var bindingsEmailAddress: String?
        @Named("Bindings.Email.Name")
        public var bindingsEmailName: String?
        @Named("Participant")
        public var participant: [String]?

        public init(
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            messagingServiceSid: String? = nil,
            attributes: String? = nil,
            state: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant.State? = nil,
            timersInactive: String? = nil,
            timersClosed: String? = nil,
            bindingsEmailAddress: String? = nil,
            bindingsEmailName: String? = nil,
            participant: [String]? = nil
        ) {
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.messagingServiceSid = messagingServiceSid
            self.attributes = attributes
            self.state = state
            self.timersInactive = timersInactive
            self.timersClosed = timersClosed
            self.bindingsEmailAddress = bindingsEmailAddress
            self.bindingsEmailName = bindingsEmailName
            self.participant = participant
        }
    }
}

extension TwilioConversationsContracts1.V1.Services {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.Conversations.V1Service]?
        public var meta: TwilioConversationsContracts1.V1.Services.Reply.List.Meta?

        public init(services: [Twilio.Conversations.V1Service]? = nil, meta: TwilioConversationsContracts1.V1.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Reply.List {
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

extension TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant.State {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initializing
        case inactive
        case active
        case closed
    }
}
