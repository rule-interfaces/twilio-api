import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1.Service {
    public struct Role: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public func role(_ sid: String) -> Twilio.Conversations.Path.V1.Service.Role { .init(contract: contract, chatServiceSid: chatServiceSid, sid: sid) }
}

extension Twilio.Conversations.Path.V1.Service.Role {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceRole {
        try await self.contract.v1.services.roles.get(chatServiceSid: self.chatServiceSid, sid: self.sid)
    }

    public func update(permission: [String]) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceRole {
        try await self.contract.v1.services.roles.update(chatServiceSid: self.chatServiceSid, sid: self.sid, TwilioConversationsContracts1.V1.Services.Roles.Request.Update(permission: permission))
    }

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v1.services.roles.delete(chatServiceSid: self.chatServiceSid, sid: self.sid) }
}
