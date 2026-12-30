import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostPrefixMatchRule: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Twilio.Webhooks.PostPrefixMatchRule.MatchType
        public var settings: [Twilio.Webhooks.SettingReference]
        public var prefix: String
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?

        public init(settings: [Twilio.Webhooks.SettingReference], prefix: String, friendlyName: String? = nil, description: String? = nil) {
            self.settings = settings
            self.prefix = prefix
            self.friendlyName = friendlyName
            self.description = description
            self.matchType = .prefixMatch
        }

        private init(matchType: Twilio.Webhooks.PostPrefixMatchRule.MatchType, settings: [Twilio.Webhooks.SettingReference], prefix: String, friendlyName: String?, description: String?) {
            self.matchType = matchType
            self.settings = settings
            self.prefix = prefix
            self.friendlyName = friendlyName
            self.description = description
        }
    }
}

extension Twilio.Webhooks.PostPrefixMatchRule.MatchType {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PostPrefixMatchRule {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prefixMatch = "PREFIX_MATCH"
    }
}
