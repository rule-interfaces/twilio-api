public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public struct Customers: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public var customers: Twilio.Trusthub.Path.V1.ComplianceInquiries.Customers { .init(contract: contract) }
}
