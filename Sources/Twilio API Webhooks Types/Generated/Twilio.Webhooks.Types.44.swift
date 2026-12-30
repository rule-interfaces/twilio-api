import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchPrefixMatchRule: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Twilio.Webhooks.PatchPrefixMatchRule.MatchType
        public var prefix: String
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?
        public var settings: [Twilio.Webhooks.SettingReference]?

        public init(prefix: String, friendlyName: String? = nil, description: String? = nil, settings: [Twilio.Webhooks.SettingReference]? = nil) {
            self.prefix = prefix
            self.friendlyName = friendlyName
            self.description = description
            self.settings = settings
            self.matchType = .prefixMatch
        }

        private init(matchType: Twilio.Webhooks.PatchPrefixMatchRule.MatchType, prefix: String, friendlyName: String?, description: String?, settings: [Twilio.Webhooks.SettingReference]?) {
            self.matchType = matchType
            self.prefix = prefix
            self.friendlyName = friendlyName
            self.description = description
            self.settings = settings
        }
    }
}

extension Twilio.Webhooks.PatchPrefixMatchRule.MatchType {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PatchPrefixMatchRule {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prefixMatch = "PREFIX_MATCH"
    }
}
