public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1.Service {
    public struct User: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let userSid: String
    }
}

extension Twilio.Chat.Path.V1.Service {
    public func user(_ userSid: String) -> Twilio.Chat.Path.V1.Service.User { .init(contract: contract, serviceSid: serviceSid, userSid: userSid) }
}

extension Twilio.Chat.Path.V1.Service.User {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceUser { try await self.contract.v1.services.users.get(serviceSid: self.serviceSid, userSid: self.userSid) }

    public func update(roleSid: String? = nil, attributes: String? = nil, friendlyName: String? = nil) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceUser {
        try await self.contract.v1.services.users.update(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            TwilioChatContracts.API.V1.Services.Users.Request.Update(roleSid: roleSid, attributes: attributes, friendlyName: friendlyName)
        )
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v1.services.users.delete(serviceSid: self.serviceSid, userSid: self.userSid) }
}
