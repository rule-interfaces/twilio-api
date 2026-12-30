public import JSON
public import JSON_Macros

extension Twilio.Accounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagingSmsPumpingProtection: Hashable, Sendable, JSON.Coded {
        public var protectionMode: String?
        public var defaultProtectionLevel: String?
        public var messageIntent: String?
        public var countrySpecificProtectionLevel: Twilio.Accounts.MessagingSmsPumpingProtection.CountrySpecificProtectionLevel?

        public init(
            protectionMode: String? = nil,
            defaultProtectionLevel: String? = nil,
            messageIntent: String? = nil,
            countrySpecificProtectionLevel: Twilio.Accounts.MessagingSmsPumpingProtection.CountrySpecificProtectionLevel? = nil
        ) {
            self.protectionMode = protectionMode
            self.defaultProtectionLevel = defaultProtectionLevel
            self.messageIntent = messageIntent
            self.countrySpecificProtectionLevel = countrySpecificProtectionLevel
        }
    }
}

extension Twilio.Accounts.MessagingSmsPumpingProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountrySpecificProtectionLevel: Hashable, Sendable, JSON.Coded {
        public var low: [String]?
        public var medium: [String]?
        public var high: [String]?
        public var disabled: [String]?

        public init(low: [String]? = nil, medium: [String]? = nil, high: [String]? = nil, disabled: [String]? = nil) {
            self.low = low
            self.medium = medium
            self.high = high
            self.disabled = disabled
        }
    }
}
