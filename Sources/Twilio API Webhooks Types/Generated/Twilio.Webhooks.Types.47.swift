import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMetadataOnlyRule: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?
        public var settings: [Twilio.Webhooks.SettingReference]?

        public init(friendlyName: String? = nil, description: String? = nil, settings: [Twilio.Webhooks.SettingReference]? = nil) {
            self.friendlyName = friendlyName
            self.description = description
            self.settings = settings
        }
    }
}
