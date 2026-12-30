public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceKnowledgeStatus: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var accountSid: String?
        public var lastStatus: String?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: String, accountSid: String? = nil, lastStatus: String? = nil, dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.accountSid = accountSid
            self.lastStatus = lastStatus
            self.dateUpdated = dateUpdated
        }
    }
}
