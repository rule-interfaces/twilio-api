public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Tollfree {
    public struct Initialize: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Tollfree {
    public var initialize: Twilio.Trusthub.Path.V1.ComplianceInquiries.Tollfree.Initialize { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Tollfree.Initialize {
    public func create(
        tollfreePhoneNumber: String,
        notificationEmail: String,
        customerProfileSid: String? = nil,
        businessName: String? = nil,
        businessWebsite: String? = nil,
        useCaseCategories: [String]? = nil,
        useCaseSummary: String? = nil,
        productionMessageSample: String? = nil,
        optInImageUrls: [String]? = nil,
        optInType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.OptInType? = nil,
        messageVolume: String? = nil,
        businessStreetAddress: String? = nil,
        businessStreetAddress2: String? = nil,
        businessCity: String? = nil,
        businessStateProvinceRegion: String? = nil,
        businessPostalCode: String? = nil,
        businessCountry: String? = nil,
        additionalInformation: String? = nil,
        businessContactFirstName: String? = nil,
        businessContactLastName: String? = nil,
        businessContactEmail: String? = nil,
        businessContactPhone: String? = nil,
        themeSetId: String? = nil,
        skipMessagingUseCase: Bool? = nil,
        businessRegistrationNumber: String? = nil,
        businessRegistrationAuthority: String? = nil,
        businessRegistrationCountry: String? = nil,
        businessType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create.BusinessType? = nil,
        doingBusinessAs: String? = nil,
        optInConfirmationMessage: String? = nil,
        helpMessageSample: String? = nil,
        privacyPolicyUrl: String? = nil,
        termsAndConditionsUrl: String? = nil,
        ageGatedContent: Bool? = nil,
        externalReferenceId: String? = nil,
        optInKeywords: [String]? = nil,
        vettingId: String? = nil,
        vettingProvider: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceTollfreeInquiry {
        try await self.contract.v1.complianceInquiries.tollfree.initialize.create(
            TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Request.Create(
                tollfreePhoneNumber: tollfreePhoneNumber,
                notificationEmail: notificationEmail,
                customerProfileSid: customerProfileSid,
                businessName: businessName,
                businessWebsite: businessWebsite,
                useCaseCategories: useCaseCategories,
                useCaseSummary: useCaseSummary,
                productionMessageSample: productionMessageSample,
                optInImageUrls: optInImageUrls,
                optInType: optInType,
                messageVolume: messageVolume,
                businessStreetAddress: businessStreetAddress,
                businessStreetAddress2: businessStreetAddress2,
                businessCity: businessCity,
                businessStateProvinceRegion: businessStateProvinceRegion,
                businessPostalCode: businessPostalCode,
                businessCountry: businessCountry,
                additionalInformation: additionalInformation,
                businessContactFirstName: businessContactFirstName,
                businessContactLastName: businessContactLastName,
                businessContactEmail: businessContactEmail,
                businessContactPhone: businessContactPhone,
                themeSetId: themeSetId,
                skipMessagingUseCase: skipMessagingUseCase,
                businessRegistrationNumber: businessRegistrationNumber,
                businessRegistrationAuthority: businessRegistrationAuthority,
                businessRegistrationCountry: businessRegistrationCountry,
                businessType: businessType,
                doingBusinessAs: doingBusinessAs,
                optInConfirmationMessage: optInConfirmationMessage,
                helpMessageSample: helpMessageSample,
                privacyPolicyUrl: privacyPolicyUrl,
                termsAndConditionsUrl: termsAndConditionsUrl,
                ageGatedContent: ageGatedContent,
                externalReferenceId: externalReferenceId,
                optInKeywords: optInKeywords,
                vettingId: vettingId,
                vettingProvider: vettingProvider
            )
        )
    }
}
