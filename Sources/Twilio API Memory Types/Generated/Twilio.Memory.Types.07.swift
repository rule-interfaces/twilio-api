public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryCore: Hashable, Sendable, JSON.Coded {
        public var content: String
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("conversationId")
        public var conversationId: String
        public var source: String?

        public init(content: String, occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, conversationId: String, source: String? = nil) {
            self.content = content
            self.occurredAt = occurredAt
            self.conversationId = conversationId
            self.source = source
        }
    }
}
