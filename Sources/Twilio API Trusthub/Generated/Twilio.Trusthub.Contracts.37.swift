public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration {
    public struct RegulatoryCompliance: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration {
    public var regulatoryCompliance: Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration.RegulatoryCompliance { .init(contract: contract) }
}
