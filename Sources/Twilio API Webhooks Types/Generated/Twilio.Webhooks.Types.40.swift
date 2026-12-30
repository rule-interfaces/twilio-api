import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDefaultRule: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Twilio.Webhooks.PostDefaultRule.MatchType
        public var settings: [Twilio.Webhooks.SettingReference]
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?

        public init(settings: [Twilio.Webhooks.SettingReference], friendlyName: String? = nil, description: String? = nil) {
            self.settings = settings
            self.friendlyName = friendlyName
            self.description = description
            self.matchType = .`default`
        }

        private init(matchType: Twilio.Webhooks.PostDefaultRule.MatchType, settings: [Twilio.Webhooks.SettingReference], friendlyName: String?, description: String?) {
            self.matchType = matchType
            self.settings = settings
            self.friendlyName = friendlyName
            self.description = description
        }
    }
}

extension Twilio.Webhooks.PostDefaultRule.MatchType {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PostDefaultRule {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default` = "DEFAULT"
    }
}
