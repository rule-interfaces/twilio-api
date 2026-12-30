public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path {
    public struct V2: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path {
    public var v2: Twilio.Conversations.Path.V2 { .init(contract: contract) }
}
