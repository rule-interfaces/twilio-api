public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public struct Tollfree: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public var tollfree: Twilio.Trusthub.Path.V1.ComplianceInquiries.Tollfree { .init(contract: contract) }
}
