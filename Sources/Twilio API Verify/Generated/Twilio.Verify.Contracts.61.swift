public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2 {
    public struct Form: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let formType: String
    }
}

extension Twilio.Verify.Path.V2 {
    public func form(_ formType: String) -> Twilio.Verify.Path.V2.Form { .init(contract: contract, formType: formType) }
}

extension Twilio.Verify.Path.V2.Form {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.Form { try await self.contract.v2.forms.get(formType: self.formType) }
}
