public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipCredentialList: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var friendlyName: String?
        public var sid: String?
        public var subresourceUris: JSON?
        public var uri: String?

        public init(
            accountSid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            friendlyName: String? = nil,
            sid: String? = nil,
            subresourceUris: JSON? = nil,
            uri: String? = nil
        ) {
            self.accountSid = accountSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.sid = sid
            self.subresourceUris = subresourceUris
            self.uri = uri
        }
    }
}
