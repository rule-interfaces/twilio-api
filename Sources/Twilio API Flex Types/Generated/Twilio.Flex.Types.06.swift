public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PluginVersion: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var pluginSid: String?
        public var accountSid: String?
        public var version: String?
        public var pluginUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var changelog: String?
        public var `private`: Bool?
        public var archived: Bool?
        public var validated: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            pluginSid: String? = nil,
            accountSid: String? = nil,
            version: String? = nil,
            pluginUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            changelog: String? = nil,
            private: Bool? = nil,
            archived: Bool? = nil,
            validated: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.pluginSid = pluginSid
            self.accountSid = accountSid
            self.version = version
            self.pluginUrl = pluginUrl
            self.changelog = changelog
            self.`private` = `private`
            self.archived = archived
            self.validated = validated
            self.dateCreated = dateCreated
            self.url = url
        }
    }
}
