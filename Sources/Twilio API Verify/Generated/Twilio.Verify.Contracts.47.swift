public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.Passkeys {
    public struct ApproveChallenge: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service.Passkeys {
    public var approveChallenge: Twilio.Verify.Path.V2.Service.Passkeys.ApproveChallenge { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.Passkeys.ApproveChallenge {
    public func create(
        id: String,
        rawId: String,
        authenticatorAttachment: TwilioVerifyContracts.API.V2.Services.Passkeys.ApproveChallenge.Request.Create.AuthenticatorAttachment,
        response: TwilioVerifyContracts.API.V2.Services.Passkeys.ApproveChallenge.Request.Create.Response
    ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Passkeys.ApproveChallenge.Reply.Create {
        try await self.contract.v2.services.passkeys.approveChallenge.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Passkeys.ApproveChallenge.Request.Create(id: id, rawId: rawId, authenticatorAttachment: authenticatorAttachment, response: response)
        )
    }
}
