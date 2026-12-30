public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public struct Evaluation: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerProfileSid: String
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public func evaluation(_ sid: String) -> Twilio.Trusthub.Path.V1.CustomerProfile.Evaluation { .init(contract: contract, customerProfileSid: customerProfileSid, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile.Evaluation {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileEvaluation {
        try await self.contract.v1.customerProfiles.evaluations.get(customerProfileSid: self.customerProfileSid, sid: self.sid)
    }
}
