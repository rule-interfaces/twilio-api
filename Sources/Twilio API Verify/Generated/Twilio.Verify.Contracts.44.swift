public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.Passkeys {
    public struct VerifyFactor: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service.Passkeys {
    public var verifyFactor: Twilio.Verify.Path.V2.Service.Passkeys.VerifyFactor { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.Passkeys.VerifyFactor {
    public func create(
        response: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.Response,
        id: String? = nil,
        rawId: String? = nil,
        authenticatorAttachment: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create.AuthenticatorAttachment? = nil
    ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Reply.Create {
        try await self.contract.v2.services.passkeys.verifyFactor.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Request.Create(response: response, id: id, rawId: rawId, authenticatorAttachment: authenticatorAttachment)
        )
    }
}
