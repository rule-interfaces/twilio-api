public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public struct Binding: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let userSid: String
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public func binding(_ sid: String) -> Twilio.IP.Messaging.Path.V2.Service.User.Binding { .init(contract: contract, serviceSid: serviceSid, userSid: userSid, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.User.Binding {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceUserBinding {
        try await self.contract.v2.services.users.bindings.get(serviceSid: self.serviceSid, userSid: self.userSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) { try await self.contract.v2.services.users.bindings.delete(serviceSid: self.serviceSid, userSid: self.userSid, sid: self.sid) }
}
