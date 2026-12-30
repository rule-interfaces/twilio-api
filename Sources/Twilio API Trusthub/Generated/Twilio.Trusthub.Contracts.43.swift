public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public struct RegistrationStep: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let registrationId: String
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public func registration(_ registrationId: String) -> Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep { .init(contract: contract, registrationId: registrationId) }
}
