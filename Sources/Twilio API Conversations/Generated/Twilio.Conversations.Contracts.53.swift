public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V2 {
    public struct ControlPlane: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V2 {
    public var controlPlane: Twilio.Conversations.Path.V2.ControlPlane { .init(contract: contract) }
}
