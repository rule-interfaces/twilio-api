public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Customers {
    public struct Initialize: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Customers {
    public var initialize: Twilio.Trusthub.Path.V1.ComplianceInquiries.Customers.Initialize { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Customers.Initialize {
    public func create(notificationEmail: String? = nil, themeSetId: String? = nil, primaryProfileSid: String? = nil) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceInquiry {
        try await self.contract.v1.complianceInquiries.customers.initialize.create(
            TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize.Request.Create(notificationEmail: notificationEmail, themeSetId: themeSetId, primaryProfileSid: primaryProfileSid)
        )
    }
}
