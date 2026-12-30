public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration.RegulatoryCompliance {
    public struct GB: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration.RegulatoryCompliance {
    public var gb: Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB { .init(contract: contract) }
}
