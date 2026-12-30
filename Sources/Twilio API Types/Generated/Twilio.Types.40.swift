public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueMember: Hashable, Sendable, JSON.Coded {
        public var callSid: String?
        public var dateEnqueued: String?
        public var position: Int64?
        public var uri: String?
        public var waitTime: Int64?
        public var queueSid: String?

        public init(callSid: String? = nil, dateEnqueued: String? = nil, position: Int64? = nil, uri: String? = nil, waitTime: Int64? = nil, queueSid: String? = nil) {
            self.callSid = callSid
            self.dateEnqueued = dateEnqueued
            self.position = position
            self.uri = uri
            self.waitTime = waitTime
            self.queueSid = queueSid
        }
    }
}
