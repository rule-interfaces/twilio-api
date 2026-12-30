import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Knowledge_Types

extension TwilioKnowledgeContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KnowledgeBases: KnowledgeBases.Interface, Sendable {
        public protocol Interface {
            var knowledge: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge { get }
            func search(
                kbId: String,
                _ request: TwilioKnowledgeContracts.API.V2.KnowledgeBases.Request.Search
            ) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V2.KnowledgeBases.Reply.Search
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases: HTTP.Interface {}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/KnowledgeBases"
        \.kbId
        "Search"
        HTTP.Body.json(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Request.Search.self)
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases {
    public enum Request {}
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var top: Int64
        @Named("knowledgeIds")
        public var knowledgeIds: [String]?

        public init(query: String, top: Int64, knowledgeIds: [String]? = nil) {
            self.query = query
            self.top = top
            self.knowledgeIds = knowledgeIds
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases {
    public enum Reply {}
}

extension TwilioKnowledgeContracts.API.V2.KnowledgeBases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var chunks: [Twilio.Knowledge.KnowledgeChunkResult]?

        public init(chunks: [Twilio.Knowledge.KnowledgeChunkResult]? = nil) {
            self.chunks = chunks
        }
    }
}
