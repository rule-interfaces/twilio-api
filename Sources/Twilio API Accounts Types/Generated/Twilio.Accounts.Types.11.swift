public import JSON
public import JSON_Macros

extension Twilio.Accounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Safelist: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var phoneNumber: String?

        public init(sid: String? = nil, phoneNumber: String? = nil) {
            self.sid = sid
            self.phoneNumber = phoneNumber
        }
    }
}
