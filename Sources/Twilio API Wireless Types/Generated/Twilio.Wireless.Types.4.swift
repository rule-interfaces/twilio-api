public import JSON
public import JSON_Macros

extension Twilio.Wireless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimUsageRecord: Hashable, Sendable, JSON.Coded {
        public var simSid: String?
        public var accountSid: String?
        public var period: JSON?
        public var commands: JSON?
        public var data: JSON?

        public init(simSid: String? = nil, accountSid: String? = nil, period: JSON? = nil, commands: JSON? = nil, data: JSON? = nil) {
            self.simSid = simSid
            self.accountSid = accountSid
            self.period = period
            self.commands = commands
            self.data = data
        }
    }
}
