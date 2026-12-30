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
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts2.V2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contexts: Contexts.Interface, Sendable {
        public protocol Interface {
            func list(
                conversationId: String,
                _ query: TwilioConversationsContracts2.V2.Conversations.Contexts.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.List
            func create(
                conversationId: String,
                _ headers: TwilioConversationsContracts2.V2.Conversations.Contexts.Request.CreateHeaders,
                _ request: TwilioConversationsContracts2.V2.Conversations.Contexts.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.Create
            func get(conversationId: String, contextId: String) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.Get
            func delete(conversationId: String, contextId: String) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts: HTTP.Interface {}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        \.conversationId
        "Contexts"
        HTTP.Query.form(TwilioConversationsContracts2.V2.Conversations.Contexts.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Conversations"
        \.conversationId
        "Contexts"
        HTTP.Header.record(TwilioConversationsContracts2.V2.Conversations.Contexts.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioConversationsContracts2.V2.Conversations.Contexts.Request.Create.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        \.conversationId
        "Contexts"
        \.contextId
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Conversations"
        \.conversationId
        "Contexts"
        \.contextId
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts {
    public enum Request {}
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var order: TwilioConversationsContracts2.V2.Conversations.Contexts.Request.ListQuery.Order?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(order: TwilioConversationsContracts2.V2.Conversations.Contexts.Request.ListQuery.Order? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.order = order
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: JSON

        public init(data: JSON) {
            self.data = data
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts {
    public enum Reply {}
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var contexts: [TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.List.Contexts]
        public var meta: TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.List.Meta

        public init(contexts: [TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.List.Contexts], meta: TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.List.Meta) {
            self.contexts = contexts
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: JSON

        public init(id: String, conversationId: String, accountId: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: JSON) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.createdAt = createdAt
            self.data = data
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: JSON

        public init(id: String, conversationId: String, accountId: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: JSON) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.createdAt = createdAt
            self.data = data
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc = "DESC"
        case asc = "ASC"
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contexts: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: JSON

        public init(id: String, conversationId: String, accountId: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, data: JSON) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.createdAt = createdAt
            self.data = data
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("previousToken")
        public var previousToken: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(key: String? = nil, pageSize: Int64? = nil, previousToken: String? = nil, nextToken: String? = nil) {
            self.key = key
            self.pageSize = pageSize
            self.previousToken = previousToken
            self.nextToken = nextToken
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioConversationsContracts2.V2.Conversations.Contexts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
