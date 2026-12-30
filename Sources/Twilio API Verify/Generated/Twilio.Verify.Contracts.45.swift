public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.Passkeys {
    public struct Factors: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service.Passkeys {
    public var factors: Twilio.Verify.Path.V2.Service.Passkeys.Factors { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.Passkeys.Factors {
    public func create(
        friendlyName: String,
        identity: String,
        config: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create.Config? = nil
    ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Reply.Create {
        try await self.contract.v2.services.passkeys.factors.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Request.Create(friendlyName: friendlyName, identity: identity, config: config)
        )
    }
}
