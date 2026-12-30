public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipCredentialListSipCredential: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var credentialListSid: String?
        public var username: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var uri: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            credentialListSid: String? = nil,
            username: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            uri: String? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.credentialListSid = credentialListSid
            self.username = username
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.uri = uri
        }
    }
}
