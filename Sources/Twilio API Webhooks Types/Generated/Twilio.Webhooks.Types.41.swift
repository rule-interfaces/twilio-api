public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrefixMatchRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("matchType")
        public let matchType: Twilio.Webhooks.PrefixMatchRule.MatchType
        public var settings: [Twilio.Webhooks.SettingReference]
        public var prefix: String
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            settings: [Twilio.Webhooks.SettingReference],
            prefix: String,
            friendlyName: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.settings = settings
            self.prefix = prefix
            self.friendlyName = friendlyName
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.matchType = .prefixMatch
        }

        private init(
            id: String,
            matchType: Twilio.Webhooks.PrefixMatchRule.MatchType,
            settings: [Twilio.Webhooks.SettingReference],
            prefix: String,
            friendlyName: String?,
            description: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.matchType = matchType
            self.settings = settings
            self.prefix = prefix
            self.friendlyName = friendlyName
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Twilio.Webhooks.PrefixMatchRule.MatchType {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PrefixMatchRule {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prefixMatch = "PREFIX_MATCH"
    }
}
