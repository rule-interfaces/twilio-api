public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1.Service {
    public struct Role: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V1.Service {
    public func role(_ sid: String) -> Twilio.IP.Messaging.Path.V1.Service.Role { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V1.Service.Role {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceRole { try await self.contract.v1.services.roles.get(serviceSid: self.serviceSid, sid: self.sid) }

    public func update(permission: [String]) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceRole {
        try await self.contract.v1.services.roles.update(serviceSid: self.serviceSid, sid: self.sid, TwilioIPMessagingContracts.API.V1.Services.Roles.Request.Update(permission: permission))
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) { try await self.contract.v1.services.roles.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
