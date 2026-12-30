public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct ComplianceInquiries: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var complianceInquiries: Twilio.Trusthub.Path.V1.ComplianceInquiries { .init(contract: contract) }
}
