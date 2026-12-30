import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Knowledge_Types

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chunks: Chunks.Interface, Sendable {
        public protocol Interface {
            func list(
                kbId: String,
                knowledgeId: String,
                _ query: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.Request.ListQuery
            ) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.Reply.List
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks: HTTP.Interface {}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/KnowledgeBases"
        \.kbId
        "Knowledge"
        \.knowledgeId
        "Chunks"
        HTTP.Query.form(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.Request.ListQuery.self)
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks {
    public enum Request {}
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks {
    public enum Reply {}
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var chunks: [Twilio.Knowledge.KnowledgeChunk]?
        public var meta: Twilio.Knowledge.KnowledgeMeta?

        public init(chunks: [Twilio.Knowledge.KnowledgeChunk]? = nil, meta: Twilio.Knowledge.KnowledgeMeta? = nil) {
            self.chunks = chunks
            self.meta = meta
        }
    }
}
