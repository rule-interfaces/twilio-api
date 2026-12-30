public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct MessagingConfiguration: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let country: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public func messagingConfiguration(_ country: String) -> Twilio.Verify.Path.V2.Service.MessagingConfiguration { .init(contract: contract, serviceSid: serviceSid, country: country) }
}

extension Twilio.Verify.Path.V2.Service.MessagingConfiguration {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceMessagingConfiguration {
        try await self.contract.v2.services.messagingConfigurations.get(serviceSid: self.serviceSid, country: self.country)
    }

    public func update(messagingServiceSid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceMessagingConfiguration {
        try await self.contract.v2.services.messagingConfigurations.update(
            serviceSid: self.serviceSid,
            country: self.country,
            TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Request.Update(messagingServiceSid: messagingServiceSid)
        )
    }

    public func delete() async throws(Twilio.Verify.Failure) { try await self.contract.v2.services.messagingConfigurations.delete(serviceSid: self.serviceSid, country: self.country) }
}
