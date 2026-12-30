public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PluginConfigurationConfiguredPlugin: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var configurationSid: String?
        public var pluginSid: String?
        public var pluginVersionSid: String?
        public var phase: Int64?
        public var pluginUrl: String?
        public var uniqueName: String?
        public var friendlyName: String?
        public var description: String?
        public var pluginArchived: Bool?
        public var version: String?
        public var changelog: String?
        public var pluginVersionArchived: Bool?
        public var `private`: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            configurationSid: String? = nil,
            pluginSid: String? = nil,
            pluginVersionSid: String? = nil,
            phase: Int64? = nil,
            pluginUrl: String? = nil,
            uniqueName: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            pluginArchived: Bool? = nil,
            version: String? = nil,
            changelog: String? = nil,
            pluginVersionArchived: Bool? = nil,
            private: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.configurationSid = configurationSid
            self.pluginSid = pluginSid
            self.pluginVersionSid = pluginVersionSid
            self.phase = phase
            self.pluginUrl = pluginUrl
            self.uniqueName = uniqueName
            self.friendlyName = friendlyName
            self.description = description
            self.pluginArchived = pluginArchived
            self.version = version
            self.changelog = changelog
            self.pluginVersionArchived = pluginVersionArchived
            self.`private` = `private`
            self.dateCreated = dateCreated
            self.url = url
        }
    }
}
