public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceKnowledgeChunk: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var content: String?
        public var metadata: JSON?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountSid: String? = nil,
            content: String? = nil,
            metadata: JSON? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountSid = accountSid
            self.content = content
            self.metadata = metadata
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
        }
    }
}
