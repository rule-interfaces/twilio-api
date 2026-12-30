public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep.RegulatoryCompliance.GB {
    public struct Initialize: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let registrationId: String
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep.RegulatoryCompliance.GB {
    public var initialize: Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep.RegulatoryCompliance.GB.Initialize { .init(contract: contract, registrationId: registrationId) }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.RegistrationStep.RegulatoryCompliance.GB.Initialize {
    public func create(isIsvEmbed: Bool? = nil, themeSetId: String? = nil) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceRegistration {
        try await self.contract.v1.complianceInquiries.registration.regulatoryCompliance.gb.initialize.create(
            registrationId: self.registrationId,
            TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRegistrationId(isIsvEmbed: isIsvEmbed, themeSetId: themeSetId)
        )
    }
}
