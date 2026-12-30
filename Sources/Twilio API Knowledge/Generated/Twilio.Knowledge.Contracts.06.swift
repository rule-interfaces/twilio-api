import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Knowledge_Types

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Knowledge: Knowledge.Interface, Sendable {
        public protocol Interface {
            var chunks: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks { get }
            func list(
                kbId: String,
                _ query: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.ListQuery
            ) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.List
            func create(kbId: String, _ request: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.Create) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.Knowledge
            func get(kbId: String, knowledgeId: String) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.Knowledge
            func update(
                kbId: String,
                knowledgeId: String,
                _ query: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.UpdateQuery,
                _ request: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.Update
            ) async throws(Twilio.Knowledge.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateReply>
            func delete(kbId: String, knowledgeId: String) async throws(Twilio.Knowledge.Failure)
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge: HTTP.Interface {}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/KnowledgeBases"
        \.kbId
        "Knowledge"
        HTTP.Query.form(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.ListQuery.self)
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/KnowledgeBases"
        \.kbId
        "Knowledge"
        HTTP.Body.json(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.Create.self)
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/KnowledgeBases"
        \.kbId
        "Knowledge"
        \.knowledgeId
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/KnowledgeBases"
        \.kbId
        "Knowledge"
        \.knowledgeId
        HTTP.Query.form(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.UpdateQuery.self)
        HTTP.Body.json(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateReply>>, Twilio.Knowledge.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateReply.coder), or: Twilio.Knowledge.Failure.refusal)
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/KnowledgeBases"
        \.kbId
        "Knowledge"
        \.knowledgeId
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge {
    public enum Request {}
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(page: Int64? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.page = page
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var source: Twilio.Knowledge.KnowledgeSourceTypes?

        public init(name: String, description: String? = nil, source: Twilio.Knowledge.KnowledgeSourceTypes? = nil) {
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var refresh: Bool?

        public init(refresh: Bool? = nil) {
            self.refresh = refresh
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var source: Twilio.Knowledge.KnowledgeSourceTypes?

        public init(name: String, description: String? = nil, source: Twilio.Knowledge.KnowledgeSourceTypes? = nil) {
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge {
    public enum Reply {}
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var knowledge: [Twilio.Knowledge.Knowledge]?
        public var meta: Twilio.Knowledge.KnowledgeMeta?

        public init(knowledge: [Twilio.Knowledge.Knowledge]? = nil, meta: Twilio.Knowledge.KnowledgeMeta? = nil) {
            self.knowledge = knowledge
            self.meta = meta
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccepted: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply {
    public enum UpdateReply: Hashable, Sendable {
        case ok(Twilio.Knowledge.Knowledge)
        case accepted(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateAccepted)
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateReply {
    static var coder: HTTP.Reply.Cases<TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Twilio.Knowledge.Knowledge.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Twilio.Knowledge.Knowledge.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Reply.UpdateAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
