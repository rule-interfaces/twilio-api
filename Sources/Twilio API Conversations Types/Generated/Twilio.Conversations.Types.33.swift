import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2SendMessagePayload: Hashable, Sendable, JSON.Coded {
        public var from: Twilio.Conversations.V2SendMessageParticipant
        public var to: [Twilio.Conversations.V2SendMessageParticipant]
        public var content: Twilio.Conversations.V2SendMessageContent
        @Named("channelSettings")
        public var channelSettings: JSON?

        public init(
            from: Twilio.Conversations.V2SendMessageParticipant,
            to: [Twilio.Conversations.V2SendMessageParticipant],
            content: Twilio.Conversations.V2SendMessageContent,
            channelSettings: JSON? = nil
        ) {
            self.from = from
            self.to = to
            self.content = content
            self.channelSettings = channelSettings
        }
    }
}
