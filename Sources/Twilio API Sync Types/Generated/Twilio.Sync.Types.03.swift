public import JSON
public import JSON_Macros

extension Twilio.Sync {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSyncStreamStreamMessage: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var data: JSON?

        public init(sid: String? = nil, data: JSON? = nil) {
            self.sid = sid
            self.data = data
        }
    }
}
