public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeChunkResult: Hashable, Sendable, JSON.Coded {
        public var content: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("chunkIndex")
        public var chunkIndex: Int64?
        @Named("documentTitle")
        public var documentTitle: String?
        @Named("documentUrl")
        public var documentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("documentNumber")
        public var documentNumber: Int64?
        public var score: Double?
        @Named("knowledgeId")
        public var knowledgeId: String?

        public init(
            content: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            chunkIndex: Int64? = nil,
            documentTitle: String? = nil,
            documentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            documentNumber: Int64? = nil,
            score: Double? = nil,
            knowledgeId: String? = nil
        ) {
            self.content = content
            self.createdAt = createdAt
            self.chunkIndex = chunkIndex
            self.documentTitle = documentTitle
            self.documentUrl = documentUrl
            self.documentNumber = documentNumber
            self.score = score
            self.knowledgeId = knowledgeId
        }
    }
}
