public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts2.V2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            func create(
                conversationId: String,
                _ request: TwilioConversationsContracts2.V2.Conversations.Actions.Request.CreateBody
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Create
            func get(conversationId: String, actionId: String) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Get
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions: HTTP.Interface {}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Conversations"
        \.conversationId
        "Actions"
        HTTP.Body.json(TwilioConversationsContracts2.V2.Conversations.Actions.Request.CreateBody.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        \.conversationId
        "Actions"
        \.actionId
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions {
    public enum Request {}
}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var payload: Twilio.Conversations.V2SendMessagePayload

        public init(type: String, payload: Twilio.Conversations.V2SendMessagePayload) {
            self.type = type
            self.payload = payload
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions {
    public enum Reply {}
}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var status: TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Create.Status
        @Named("conversationId")
        public var conversationId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var related: [String: String]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("failureReason")
        public var failureReason: String?

        public init(
            id: String,
            type: String,
            status: TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Create.Status,
            conversationId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            related: [String: String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failureReason: String? = nil
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.conversationId = conversationId
            self.createdAt = createdAt
            self.related = related
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.failureReason = failureReason
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var status: TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Get.Status
        @Named("conversationId")
        public var conversationId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var related: [String: String]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("failureReason")
        public var failureReason: String?

        public init(
            id: String,
            type: String,
            status: TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Get.Status,
            conversationId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            related: [String: String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failureReason: String? = nil
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.conversationId = conversationId
            self.createdAt = createdAt
            self.related = related
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.failureReason = failureReason
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case other(String)
    }
}
