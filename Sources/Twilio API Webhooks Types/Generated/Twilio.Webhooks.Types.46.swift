import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDefaultRule: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public let matchType: Twilio.Webhooks.PatchDefaultRule.MatchType
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?
        public var settings: [Twilio.Webhooks.SettingReference]?

        public init(friendlyName: String? = nil, description: String? = nil, settings: [Twilio.Webhooks.SettingReference]? = nil) {
            self.friendlyName = friendlyName
            self.description = description
            self.settings = settings
            self.matchType = .`default`
        }

        private init(matchType: Twilio.Webhooks.PatchDefaultRule.MatchType, friendlyName: String?, description: String?, settings: [Twilio.Webhooks.SettingReference]?) {
            self.matchType = matchType
            self.friendlyName = friendlyName
            self.description = description
            self.settings = settings
        }
    }
}

extension Twilio.Webhooks.PatchDefaultRule.MatchType {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PatchDefaultRule {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default` = "DEFAULT"
    }
}
