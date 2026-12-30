public import JSON
public import JSON_Macros

extension Twilio.IAM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKeys: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var friendlyName: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var flags: [String]?

        public init(sid: String? = nil, friendlyName: String? = nil, dateCreated: String? = nil, dateUpdated: String? = nil, flags: [String]? = nil) {
            self.sid = sid
            self.friendlyName = friendlyName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.flags = flags
        }
    }
}
