public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trunking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrunkOriginationUrl: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var sid: String?
        public var trunkSid: String?
        public var weight: Int64?
        public var enabled: Bool?
        public var sipUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var friendlyName: String?
        public var priority: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            sid: String? = nil,
            trunkSid: String? = nil,
            weight: Int64? = nil,
            enabled: Bool? = nil,
            sipUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            priority: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.sid = sid
            self.trunkSid = trunkSid
            self.weight = weight
            self.enabled = enabled
            self.sipUrl = sipUrl
            self.friendlyName = friendlyName
            self.priority = priority
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}
