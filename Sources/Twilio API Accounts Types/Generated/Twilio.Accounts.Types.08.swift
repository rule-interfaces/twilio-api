public import JSON
public import JSON_Macros

extension Twilio.Accounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagingGeopermissionsInheritance: Hashable, Sendable, JSON.Coded {
        public var inheritance: Bool?

        public init(inheritance: Bool? = nil) {
            self.inheritance = inheritance
        }
    }
}
