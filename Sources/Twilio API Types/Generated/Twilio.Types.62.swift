public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipIpAccessControlListSipIpAddress: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var ipAddress: String?
        public var cidrPrefixLength: Int64?
        public var ipAccessControlListSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var uri: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            ipAddress: String? = nil,
            cidrPrefixLength: Int64? = nil,
            ipAccessControlListSid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            uri: String? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.ipAddress = ipAddress
            self.cidrPrefixLength = cidrPrefixLength
            self.ipAccessControlListSid = ipAccessControlListSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.uri = uri
        }
    }
}
