import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostExactMatchRule: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Twilio.Webhooks.PostExactMatchRule.MatchType
        public var settings: [Twilio.Webhooks.SettingReference]
        public var value: String
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?

        public init(settings: [Twilio.Webhooks.SettingReference], value: String, friendlyName: String? = nil, description: String? = nil) {
            self.settings = settings
            self.value = value
            self.friendlyName = friendlyName
            self.description = description
            self.matchType = .exactMatch
        }

        private init(matchType: Twilio.Webhooks.PostExactMatchRule.MatchType, settings: [Twilio.Webhooks.SettingReference], value: String, friendlyName: String?, description: String?) {
            self.matchType = matchType
            self.settings = settings
            self.value = value
            self.friendlyName = friendlyName
            self.description = description
        }
    }
}

extension Twilio.Webhooks.PostExactMatchRule.MatchType {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PostExactMatchRule {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exactMatch = "EXACT_MATCH"
    }
}
