import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1.Service {
    public struct Binding: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public func binding(_ sid: String) -> Twilio.Conversations.Path.V1.Service.Binding { .init(contract: contract, chatServiceSid: chatServiceSid, sid: sid) }
}

extension Twilio.Conversations.Path.V1.Service.Binding {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceBinding {
        try await self.contract.v1.services.bindings.get(chatServiceSid: self.chatServiceSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v1.services.bindings.delete(chatServiceSid: self.chatServiceSid, sid: self.sid) }
}
