public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipIpAccessControlList: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var subresourceUris: JSON?
        public var uri: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            subresourceUris: JSON? = nil,
            uri: String? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.subresourceUris = subresourceUris
            self.uri = uri
        }
    }
}
