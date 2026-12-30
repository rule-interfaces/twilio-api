public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageMedia: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var contentType: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var parentSid: String?
        public var sid: String?
        public var uri: String?

        public init(accountSid: String? = nil, contentType: String? = nil, dateCreated: String? = nil, dateUpdated: String? = nil, parentSid: String? = nil, sid: String? = nil, uri: String? = nil) {
            self.accountSid = accountSid
            self.contentType = contentType
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.parentSid = parentSid
            self.sid = sid
            self.uri = uri
        }
    }
}
