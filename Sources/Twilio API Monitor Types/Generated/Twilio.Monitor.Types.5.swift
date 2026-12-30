public import JSON
public import JSON_Macros

extension Twilio.Monitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2AlarmSidRepsonse: Hashable, Sendable, JSON.Coded {
        public var sid: String?

        public init(sid: String? = nil) {
            self.sid = sid
        }
    }
}
