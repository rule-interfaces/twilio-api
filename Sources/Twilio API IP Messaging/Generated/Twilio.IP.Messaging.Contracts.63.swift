public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service {
    public struct User: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let userSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service {
    public func user(_ userSid: String) -> Twilio.IP.Messaging.Path.V2.Service.User { .init(contract: contract, serviceSid: serviceSid, userSid: userSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceUser {
        try await self.contract.v2.services.users.get(serviceSid: self.serviceSid, userSid: self.userSid)
    }

    public func update(
        roleSid: String? = nil,
        attributes: String? = nil,
        friendlyName: String? = nil,
        xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Users.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceUser {
        try await self.contract.v2.services.users.update(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            TwilioIPMessagingContracts.API.V2.Services.Users.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioIPMessagingContracts.API.V2.Services.Users.Request.Update(roleSid: roleSid, attributes: attributes, friendlyName: friendlyName)
        )
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) { try await self.contract.v2.services.users.delete(serviceSid: self.serviceSid, userSid: self.userSid) }
}
