public import JSON
public import JSON_Macros

extension Twilio.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DialingPermissionsCountryDialingPermissionsHrsPrefixes: Hashable, Sendable, JSON.Coded {
        public var prefix: String?

        public init(prefix: String? = nil) {
            self.prefix = prefix
        }
    }
}
