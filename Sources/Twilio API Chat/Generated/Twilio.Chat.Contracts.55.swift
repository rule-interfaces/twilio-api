public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service {
    public struct Binding: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Chat.Path.V2.Service {
    public func binding(_ sid: String) -> Twilio.Chat.Path.V2.Service.Binding { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Chat.Path.V2.Service.Binding {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceBinding { try await self.contract.v2.services.bindings.get(serviceSid: self.serviceSid, sid: self.sid) }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v2.services.bindings.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
