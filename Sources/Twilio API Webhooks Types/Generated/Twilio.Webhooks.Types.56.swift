import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingReference: Hashable, Sendable, JSON.Coded {
        @Named("settingId")
        public var settingId: String
        public var percentage: Int64

        public init(settingId: String, percentage: Int64) {
            self.settingId = settingId
            self.percentage = percentage
        }
    }
}
