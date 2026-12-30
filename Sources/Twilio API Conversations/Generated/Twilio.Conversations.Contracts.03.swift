public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path {
    public struct V1: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path {
    public var v1: Twilio.Conversations.Path.V1 { .init(contract: contract) }
}
