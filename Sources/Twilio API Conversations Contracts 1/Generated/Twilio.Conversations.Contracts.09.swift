public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConversationWithParticipants: ConversationWithParticipants.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders,
                _ request: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Conversations.V1ConversationWithParticipants>
        }
    }
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ConversationWithParticipants"
        HTTP.Header.record(TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Conversations.V1ConversationWithParticipants.Codec>>, Twilio.Conversations.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Conversations.V1ConversationWithParticipants.coder)), or: Twilio.Conversations.Failure.refusal)
    }
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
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
        public var state: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create.State?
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
            state: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create.State? = nil,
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

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create.State {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initializing
        case inactive
        case active
        case closed
    }
}
