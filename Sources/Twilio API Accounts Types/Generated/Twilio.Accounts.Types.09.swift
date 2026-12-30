public import JSON
public import JSON_Macros

extension Twilio.Accounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagingGeopermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: JSON?

        public init(permissions: JSON? = nil) {
            self.permissions = permissions
        }
    }
}
