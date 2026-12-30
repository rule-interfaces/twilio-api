public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1.Service {
    public struct User: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let userSid: String
    }
}

extension Twilio.IP.Messaging.Path.V1.Service {
    public func user(_ userSid: String) -> Twilio.IP.Messaging.Path.V1.Service.User { .init(contract: contract, serviceSid: serviceSid, userSid: userSid) }
}

extension Twilio.IP.Messaging.Path.V1.Service.User {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceUser {
        try await self.contract.v1.services.users.get(serviceSid: self.serviceSid, userSid: self.userSid)
    }

    public func update(roleSid: String? = nil, attributes: String? = nil, friendlyName: String? = nil) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceUser {
        try await self.contract.v1.services.users.update(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            TwilioIPMessagingContracts.API.V1.Services.Users.Request.Update(roleSid: roleSid, attributes: attributes, friendlyName: friendlyName)
        )
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) { try await self.contract.v1.services.users.delete(serviceSid: self.serviceSid, userSid: self.userSid) }
}
