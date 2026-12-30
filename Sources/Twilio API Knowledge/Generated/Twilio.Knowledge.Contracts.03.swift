public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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
public import Twilio_API_Knowledge_Types

extension TwilioKnowledgeContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Knowledge: Knowledge.Interface, Sendable {
        public protocol Interface {
            var status: TwilioKnowledgeContracts.API.V1.Knowledge.Status { get }
            var chunks: TwilioKnowledgeContracts.API.V1.Knowledge.Chunks { get }
            func list(_ query: TwilioKnowledgeContracts.API.V1.Knowledge.Request.ListQuery) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V1.Knowledge.Reply.List
            func create(_ request: TwilioKnowledgeContracts.API.V1.Knowledge.Request.Create) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.ServiceKnowledge
            func get(id: String) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.ServiceKnowledge
            func update(id: String, _ request: TwilioKnowledgeContracts.API.V1.Knowledge.Request.Update) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.ServiceKnowledge
            func delete(id: String) async throws(Twilio.Knowledge.Failure)
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge: HTTP.Interface {}

extension TwilioKnowledgeContracts.API.V1.Knowledge.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Knowledge"
        HTTP.Query.form(TwilioKnowledgeContracts.API.V1.Knowledge.Request.ListQuery.self)
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Knowledge"
        HTTP.Body.json(TwilioKnowledgeContracts.API.V1.Knowledge.Request.Create.self)
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Knowledge"
        \.id
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/Knowledge"
        \.id
        HTTP.Body.json(TwilioKnowledgeContracts.API.V1.Knowledge.Request.Update.self)
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Knowledge"
        \.id
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge {
    public enum Request {}
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Page")
        public var page: Int64?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("PageToken")
        public var pageToken: String?
        @Named("Tags")
        public var tags: String?

        public init(page: Int64? = nil, pageSize: Int64? = nil, pageToken: String? = nil, tags: String? = nil) {
            self.page = page
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.tags = tags
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var description: String?
        public var knowledgeSourceDetails: JSON?
        public var policy: Twilio.Knowledge.ServiceCreatePolicyRequest?
        public var embeddingModel: String?

        public init(
            name: String,
            type: String,
            description: String? = nil,
            knowledgeSourceDetails: JSON? = nil,
            policy: Twilio.Knowledge.ServiceCreatePolicyRequest? = nil,
            embeddingModel: String? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.knowledgeSourceDetails = knowledgeSourceDetails
            self.policy = policy
            self.embeddingModel = embeddingModel
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var knowledgeSourceDetails: JSON?
        public var name: String?
        public var policy: Twilio.Knowledge.ServiceCreatePolicyRequest?
        public var type: String?
        public var embeddingModel: String?

        public init(
            description: String? = nil,
            knowledgeSourceDetails: JSON? = nil,
            name: String? = nil,
            policy: Twilio.Knowledge.ServiceCreatePolicyRequest? = nil,
            type: String? = nil,
            embeddingModel: String? = nil
        ) {
            self.description = description
            self.knowledgeSourceDetails = knowledgeSourceDetails
            self.name = name
            self.policy = policy
            self.type = type
            self.embeddingModel = embeddingModel
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge {
    public enum Reply {}
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var knowledge: [TwilioKnowledgeContracts.API.V1.Knowledge.Reply.List.Knowledge]?
        public var meta: TwilioKnowledgeContracts.API.V1.Knowledge.Reply.List.Meta?

        public init(knowledge: [TwilioKnowledgeContracts.API.V1.Knowledge.Reply.List.Knowledge]? = nil, meta: TwilioKnowledgeContracts.API.V1.Knowledge.Reply.List.Meta? = nil) {
            self.knowledge = knowledge
            self.meta = meta
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Knowledge: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: String
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var accountSid: String?
        public var knowledgeSourceDetails: JSON?
        public var status: String?
        public var url: String?
        public var embeddingModel: String?

        public init(
            id: String,
            name: String,
            type: String,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            accountSid: String? = nil,
            knowledgeSourceDetails: JSON? = nil,
            status: String? = nil,
            url: String? = nil,
            embeddingModel: String? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.description = description
            self.accountSid = accountSid
            self.knowledgeSourceDetails = knowledgeSourceDetails
            self.status = status
            self.url = url
            self.embeddingModel = embeddingModel
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Reply.List {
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
