public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutgoingCallerId: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var friendlyName: String?
        public var accountSid: String?
        public var phoneNumber: String?
        public var uri: String?

        public init(
            sid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            friendlyName: String? = nil,
            accountSid: String? = nil,
            phoneNumber: String? = nil,
            uri: String? = nil
        ) {
            self.sid = sid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.accountSid = accountSid
            self.phoneNumber = phoneNumber
            self.uri = uri
        }
    }
}
