public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct Verification: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public func verification(_ sid: String) -> Twilio.Verify.Path.V2.Service.Verification { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Verify.Path.V2.Service.Verification {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceVerification { try await self.contract.v2.services.verifications.get(serviceSid: self.serviceSid, sid: self.sid) }

    public func update(status: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Update.Status) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceVerification {
        try await self.contract.v2.services.verifications.update(serviceSid: self.serviceSid, sid: self.sid, TwilioVerifyContracts.API.V2.Services.Verifications.Request.Update(status: status))
    }
}
