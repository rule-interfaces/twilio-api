public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.Passkeys {
    public struct Challenges: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service.Passkeys {
    public var challenges: Twilio.Verify.Path.V2.Service.Passkeys.Challenges { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.Passkeys.Challenges {
    public func create(identity: String? = nil, factorSid: String? = nil) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Reply.Create {
        try await self.contract.v2.services.passkeys.challenges.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Request.Create(identity: identity, factorSid: factorSid)
        )
    }
}
