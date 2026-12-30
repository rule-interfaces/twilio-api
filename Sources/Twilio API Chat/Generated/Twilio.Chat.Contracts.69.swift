public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service.User {
    public struct Binding: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let userSid: String
        package let sid: String
    }
}

extension Twilio.Chat.Path.V2.Service.User {
    public func binding(_ sid: String) -> Twilio.Chat.Path.V2.Service.User.Binding { .init(contract: contract, serviceSid: serviceSid, userSid: userSid, sid: sid) }
}

extension Twilio.Chat.Path.V2.Service.User.Binding {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceUserBinding {
        try await self.contract.v2.services.users.bindings.get(serviceSid: self.serviceSid, userSid: self.userSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v2.services.users.bindings.delete(serviceSid: self.serviceSid, userSid: self.userSid, sid: self.sid) }
}
