public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1 {
    public struct SenderIdRegistration: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let bundleSid: String
    }
}

extension Twilio.Numbers.Path.V1 {
    public func senderIdRegistration(_ bundleSid: String) -> Twilio.Numbers.Path.V1.SenderIdRegistration { .init(contract: contract, bundleSid: bundleSid) }
}

extension Twilio.Numbers.Path.V1.SenderIdRegistration {
    public func createEmbeddedSession(themeSetId: String? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1CreateEmbeddedSessionResponse {
        try await self.contract.v1.senderIdRegistrations.createEmbeddedSession(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V1.SenderIdRegistrations.Request.CreateEmbeddedSession(themeSetId: themeSetId)
        )
    }
}
