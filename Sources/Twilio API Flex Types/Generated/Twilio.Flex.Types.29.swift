public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1WebChannel: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var flexFlowSid: String?
        public var sid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountSid: String? = nil,
            flexFlowSid: String? = nil,
            sid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountSid = accountSid
            self.flexFlowSid = flexFlowSid
            self.sid = sid
            self.url = url
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
        }
    }
}
