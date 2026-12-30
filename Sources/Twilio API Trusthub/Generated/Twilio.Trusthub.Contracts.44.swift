public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep {
    public struct RegulatoryCompliance: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let registrationId: String
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep {
    public var regulatoryCompliance: Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep.RegulatoryCompliance { .init(contract: contract, registrationId: registrationId) }
}
