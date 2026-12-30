public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public struct Customer: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerId: String
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries {
    public func customer(_ customerId: String) -> Twilio.Trusthub.Path.V1.ComplianceInquiries.Customer { .init(contract: contract, customerId: customerId) }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Customer {
    public func initialize(primaryProfileSid: String, themeSetId: String? = nil) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceInquiry {
        try await self.contract.v1.complianceInquiries.customers.initializeCustomerId(
            customerId: self.customerId,
            TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Request.InitializeCustomerId(primaryProfileSid: primaryProfileSid, themeSetId: themeSetId)
        )
    }
}
