public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.A2p.BrandRegistration {
    public struct Vettings: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let brandRegistrationSid: String
    }
}

extension Twilio.Messaging.Path.V1.A2p.BrandRegistration {
    public var vettings: Twilio.Messaging.Path.V1.A2p.BrandRegistration.Vettings { .init(contract: contract, brandRegistrationSid: brandRegistrationSid) }
}

extension Twilio.Messaging.Path.V1.A2p.BrandRegistration.Vettings {
    public func list(
        vettingProvider: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.ListQuery.VettingProvider? = nil
    ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Reply.List {
        try await self.contract.v1.a2p.brandRegistrations.vettings.list(
            brandRegistrationSid: self.brandRegistrationSid,
            TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.ListQuery(vettingProvider: vettingProvider)
        )
    }

    public func create(
        vettingProvider: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create.VettingProvider,
        vettingId: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrationsBrandVetting {
        try await self.contract.v1.a2p.brandRegistrations.vettings.create(
            brandRegistrationSid: self.brandRegistrationSid,
            TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create(vettingProvider: vettingProvider, vettingId: vettingId)
        ).body
    }

    public func createReply(
        vettingProvider: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create.VettingProvider,
        vettingId: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1BrandRegistrationsBrandVetting> {
        try await self.contract.v1.a2p.brandRegistrations.vettings.create(
            brandRegistrationSid: self.brandRegistrationSid,
            TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create(vettingProvider: vettingProvider, vettingId: vettingId)
        )
    }
}
