public import JSON
public import JSON_Macros

extension Twilio.Organizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimEmailAddress: Hashable, Sendable, JSON.Coded {
        public var primary: Bool?
        public var value: String?
        public var type: String?

        public init(primary: Bool? = nil, value: String? = nil, type: String? = nil) {
            self.primary = primary
            self.value = value
            self.type = type
        }
    }
}
