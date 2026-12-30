import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelSetting: Hashable, Sendable, JSON.Coded {
        @Named("statusTimeouts")
        public var statusTimeouts: Twilio.Conversations.V2StatusTimeouts?
        @Named("captureRules")
        public var captureRules: [Twilio.Conversations.V2CaptureRule]?

        public init(statusTimeouts: Twilio.Conversations.V2StatusTimeouts? = nil, captureRules: [Twilio.Conversations.V2CaptureRule]? = nil) {
            self.statusTimeouts = statusTimeouts
            self.captureRules = captureRules
        }
    }
}
