public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V2.ControlPlane {
    public struct Operations: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V2.ControlPlane {
    public var operations: Twilio.Conversations.Path.V2.ControlPlane.Operations { .init(contract: contract) }
}
