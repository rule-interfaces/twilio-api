public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExactMatchRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("matchType")
        public let matchType: Twilio.Webhooks.ExactMatchRule.MatchType
        public var settings: [Twilio.Webhooks.SettingReference]
        public var value: String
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
            value: String,
            friendlyName: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.settings = settings
            self.value = value
            self.friendlyName = friendlyName
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.matchType = .exactMatch
        }

        private init(
            id: String,
            matchType: Twilio.Webhooks.ExactMatchRule.MatchType,
            settings: [Twilio.Webhooks.SettingReference],
            value: String,
            friendlyName: String?,
            description: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.matchType = matchType
            self.settings = settings
            self.value = value
            self.friendlyName = friendlyName
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Twilio.Webhooks.ExactMatchRule.MatchType {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.ExactMatchRule {
    public enum MatchType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exactMatch = "EXACT_MATCH"
    }
}
