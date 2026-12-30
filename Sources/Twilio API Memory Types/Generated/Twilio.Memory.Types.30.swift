public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecallObservationInfo: Hashable, Sendable, JSON.Coded {
        public var content: String
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var source: String
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("conversationIds")
        public var conversationIds: [String]?
        public var score: Double?

        public init(
            content: String,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            source: String,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            conversationIds: [String]? = nil,
            score: Double? = nil
        ) {
            self.content = content
            self.occurredAt = occurredAt
            self.source = source
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.conversationIds = conversationIds
            self.score = score
        }
    }
}
