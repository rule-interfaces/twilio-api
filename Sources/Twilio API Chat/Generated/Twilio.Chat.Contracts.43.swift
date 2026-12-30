public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1.Service {
    public struct Role: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Chat.Path.V1.Service {
    public func role(_ sid: String) -> Twilio.Chat.Path.V1.Service.Role { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Chat.Path.V1.Service.Role {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceRole { try await self.contract.v1.services.roles.get(serviceSid: self.serviceSid, sid: self.sid) }

    public func update(permission: [String]) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceRole {
        try await self.contract.v1.services.roles.update(serviceSid: self.serviceSid, sid: self.sid, TwilioChatContracts.API.V1.Services.Roles.Request.Update(permission: permission))
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v1.services.roles.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
