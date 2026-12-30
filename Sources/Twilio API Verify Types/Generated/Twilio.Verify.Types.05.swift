public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceEntityChallengeNotification: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var entitySid: String?
        public var identity: String?
        public var challengeSid: String?
        public var priority: String?
        public var ttl: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            entitySid: String? = nil,
            identity: String? = nil,
            challengeSid: String? = nil,
            priority: String? = nil,
            ttl: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.entitySid = entitySid
            self.identity = identity
            self.challengeSid = challengeSid
            self.priority = priority
            self.ttl = ttl
            self.dateCreated = dateCreated
        }
    }
}
