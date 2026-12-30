public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public struct Registration: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public var registration: Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration { .init(contract: contract) }
}
