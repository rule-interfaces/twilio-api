public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2 {
    public struct Attempt: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let sid: String
    }
}

extension Twilio.Verify.Path.V2 {
    public func attempt(_ sid: String) -> Twilio.Verify.Path.V2.Attempt { .init(contract: contract, sid: sid) }
}

extension Twilio.Verify.Path.V2.Attempt {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.VerificationAttempt { try await self.contract.v2.attempts.get(sid: self.sid) }
}
