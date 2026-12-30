public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Queue: Hashable, Sendable, JSON.Coded {
        public var dateUpdated: String?
        public var currentSize: Int64?
        public var friendlyName: String?
        public var uri: String?
        public var accountSid: String?
        public var averageWaitTime: Int64?
        public var sid: String?
        public var dateCreated: String?
        public var maxSize: Int64?

        public init(
            dateUpdated: String? = nil,
            currentSize: Int64? = nil,
            friendlyName: String? = nil,
            uri: String? = nil,
            accountSid: String? = nil,
            averageWaitTime: Int64? = nil,
            sid: String? = nil,
            dateCreated: String? = nil,
            maxSize: Int64? = nil
        ) {
            self.dateUpdated = dateUpdated
            self.currentSize = currentSize
            self.friendlyName = friendlyName
            self.uri = uri
            self.accountSid = accountSid
            self.averageWaitTime = averageWaitTime
            self.sid = sid
            self.dateCreated = dateCreated
            self.maxSize = maxSize
        }
    }
}
