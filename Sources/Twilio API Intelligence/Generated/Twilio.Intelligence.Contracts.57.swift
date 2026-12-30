public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3 {
    public struct Conversation: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let id: String
    }
}

extension Twilio.Intelligence.Path.V3 {
    public func conversation(_ id: String) -> Twilio.Intelligence.Path.V3.Conversation { .init(contract: contract, id: id) }
}

extension Twilio.Intelligence.Path.V3.Conversation {
    public func get() async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.Conversations.Reply.Get { try await self.contract.v3.conversations.get(id: self.id) }
}
