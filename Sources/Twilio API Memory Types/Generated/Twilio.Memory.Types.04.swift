public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservationCreateRequest: Hashable, Sendable, JSON.Coded {
        public var content: String
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var source: String
        @Named("conversationIds")
        public var conversationIds: [String]?

        public init(content: String, occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, source: String, conversationIds: [String]? = nil) {
            self.content = content
            self.occurredAt = occurredAt
            self.source = source
            self.conversationIds = conversationIds
        }
    }
}
