public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPolicyTarget: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var connectionPolicySid: String?
        public var sid: String?
        public var friendlyName: String?
        public var target: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var priority: Int64?
        public var weight: Int64?
        public var enabled: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            connectionPolicySid: String? = nil,
            sid: String? = nil,
            friendlyName: String? = nil,
            target: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            priority: Int64? = nil,
            weight: Int64? = nil,
            enabled: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.connectionPolicySid = connectionPolicySid
            self.sid = sid
            self.friendlyName = friendlyName
            self.target = target
            self.priority = priority
            self.weight = weight
            self.enabled = enabled
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}
