public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRateLimitBucket: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var rateLimitSid: String?
        public var serviceSid: String?
        public var accountSid: String?
        public var max: Int64?
        public var interval: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            rateLimitSid: String? = nil,
            serviceSid: String? = nil,
            accountSid: String? = nil,
            max: Int64? = nil,
            interval: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.rateLimitSid = rateLimitSid
            self.serviceSid = serviceSid
            self.accountSid = accountSid
            self.max = max
            self.interval = interval
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}
