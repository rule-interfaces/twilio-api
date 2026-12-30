public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallPayments: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var callSid: String?
        public var sid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var uri: String?

        public init(accountSid: String? = nil, callSid: String? = nil, sid: String? = nil, dateCreated: String? = nil, dateUpdated: String? = nil, uri: String? = nil) {
            self.accountSid = accountSid
            self.callSid = callSid
            self.sid = sid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.uri = uri
        }
    }
}
