import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1 {
    public struct Role: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1 {
    public func role(_ sid: String) -> Twilio.Conversations.Path.V1.Role { .init(contract: contract, sid: sid) }
}

extension Twilio.Conversations.Path.V1.Role {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Role { try await self.contract.v1.roles.get(sid: self.sid) }

    public func update(permission: [String]) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Role {
        try await self.contract.v1.roles.update(sid: self.sid, TwilioConversationsContracts1.V1.Roles.Request.Update(permission: permission))
    }

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v1.roles.delete(sid: self.sid) }
}
