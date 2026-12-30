public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep.RegulatoryCompliance {
    public struct GB: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let registrationId: String
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep.RegulatoryCompliance {
    public var gb: Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep.RegulatoryCompliance.GB { .init(contract: contract, registrationId: registrationId) }
}
