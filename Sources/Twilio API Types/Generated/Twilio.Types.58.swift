public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipDomainSipIpAccessControlListMapping: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var domainSid: String?
        public var friendlyName: String?
        public var sid: String?
        public var uri: String?

        public init(accountSid: String? = nil, dateCreated: String? = nil, dateUpdated: String? = nil, domainSid: String? = nil, friendlyName: String? = nil, sid: String? = nil, uri: String? = nil) {
            self.accountSid = accountSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.domainSid = domainSid
            self.friendlyName = friendlyName
            self.sid = sid
            self.uri = uri
        }
    }
}
