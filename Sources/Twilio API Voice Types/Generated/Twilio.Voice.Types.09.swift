public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpRecord: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var sid: String?
        public var friendlyName: String?
        public var ipAddress: String?
        public var cidrPrefixLength: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            sid: String? = nil,
            friendlyName: String? = nil,
            ipAddress: String? = nil,
            cidrPrefixLength: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.sid = sid
            self.friendlyName = friendlyName
            self.ipAddress = ipAddress
            self.cidrPrefixLength = cidrPrefixLength
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}
