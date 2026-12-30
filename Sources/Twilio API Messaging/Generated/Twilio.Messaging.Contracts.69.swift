public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Tollfree {
    public struct Verification: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let sid: String
    }
}

extension Twilio.Messaging.Path.V1.Tollfree {
    public func verification(_ sid: String) -> Twilio.Messaging.Path.V1.Tollfree.Verification { .init(contract: contract, sid: sid) }
}

extension Twilio.Messaging.Path.V1.Tollfree.Verification {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1TollfreeVerification { try await self.contract.v1.tollfree.verifications.get(sid: self.sid) }

    public func update(
        businessName: String? = nil,
        businessWebsite: String? = nil,
        notificationEmail: String? = nil,
        useCaseCategories: [TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.UseCaseCategories]? = nil,
        useCaseSummary: String? = nil,
        productionMessageSample: String? = nil,
        optInImageUrls: [String]? = nil,
        optInType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.OptInType? = nil,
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
        editReason: String? = nil,
        businessRegistrationNumber: String? = nil,
        businessRegistrationAuthority: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.BusinessRegistrationAuthority? = nil,
        businessRegistrationCountry: String? = nil,
        businessType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update.BusinessType? = nil,
        businessRegistrationPhoneNumber: String? = nil,
        doingBusinessAs: String? = nil,
        optInConfirmationMessage: String? = nil,
        helpMessageSample: String? = nil,
        privacyPolicyUrl: String? = nil,
        termsAndConditionsUrl: String? = nil,
        ageGatedContent: Bool? = nil,
        optInKeywords: [String]? = nil,
        vettingProvider: String? = nil,
        vettingId: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1TollfreeVerification {
        try await self.contract.v1.tollfree.verifications.update(
            sid: self.sid,
            TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Update(
                businessName: businessName,
                businessWebsite: businessWebsite,
                notificationEmail: notificationEmail,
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
                editReason: editReason,
                businessRegistrationNumber: businessRegistrationNumber,
                businessRegistrationAuthority: businessRegistrationAuthority,
                businessRegistrationCountry: businessRegistrationCountry,
                businessType: businessType,
                businessRegistrationPhoneNumber: businessRegistrationPhoneNumber,
                doingBusinessAs: doingBusinessAs,
                optInConfirmationMessage: optInConfirmationMessage,
                helpMessageSample: helpMessageSample,
                privacyPolicyUrl: privacyPolicyUrl,
                termsAndConditionsUrl: termsAndConditionsUrl,
                ageGatedContent: ageGatedContent,
                optInKeywords: optInKeywords,
                vettingProvider: vettingProvider,
                vettingId: vettingId
            )
        )
    }

    public func delete() async throws(Twilio.Messaging.Failure) { try await self.contract.v1.tollfree.verifications.delete(sid: self.sid) }
}
