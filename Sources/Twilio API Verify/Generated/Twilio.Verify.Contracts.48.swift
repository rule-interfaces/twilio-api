public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct AccessToken: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public func accessToken(_ sid: String) -> Twilio.Verify.Path.V2.Service.AccessToken { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Verify.Path.V2.Service.AccessToken {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceAccessToken { try await self.contract.v2.services.accessTokens.get(serviceSid: self.serviceSid, sid: self.sid) }
}
