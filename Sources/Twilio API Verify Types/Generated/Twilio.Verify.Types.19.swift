public import JSON
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationTemplate: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var channels: [String]?
        public var translations: JSON?

        public init(sid: String? = nil, accountSid: String? = nil, friendlyName: String? = nil, channels: [String]? = nil, translations: JSON? = nil) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.channels = channels
            self.translations = translations
        }
    }
}
