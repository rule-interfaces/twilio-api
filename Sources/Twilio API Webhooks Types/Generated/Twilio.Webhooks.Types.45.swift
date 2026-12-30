import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchExactMatchRule: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Twilio.Webhooks.PatchExactMatchRule.MatchType
        public var value: String
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?
        public var settings: [Twilio.Webhooks.SettingReference]?

        public init(value: String, friendlyName: String? = nil, description: String? = nil, settings: [Twilio.Webhooks.SettingReference]? = nil) {
            self.value = value
            self.friendlyName = friendlyName
            self.description = description
            self.settings = settings
            self.matchType = .exactMatch
        }

        private init(matchType: Twilio.Webhooks.PatchExactMatchRule.MatchType, value: String, friendlyName: String?, description: String?, settings: [Twilio.Webhooks.SettingReference]?) {
            self.matchType = matchType
            self.value = value
            self.friendlyName = friendlyName
            self.description = description
            self.settings = settings
        }
    }
}

extension Twilio.Webhooks.PatchExactMatchRule.MatchType {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PatchExactMatchRule {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exactMatch = "EXACT_MATCH"
    }
}
