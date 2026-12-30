public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Tollfree {
    public struct Verifications: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1.Tollfree {
    public var verifications: Twilio.Messaging.Path.V1.Tollfree.Verifications { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V1.Tollfree.Verifications {
    public func list(
        tollfreePhoneNumberSid: String? = nil,
        status: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.ListQuery.Status? = nil,
        externalReferenceId: String? = nil,
        includeSubAccounts: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        trustProductSid: [String]? = nil
    ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Tollfree.Verifications.Reply.List {
        try await self.contract.v1.tollfree.verifications.list(
            TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.ListQuery(
                tollfreePhoneNumberSid: tollfreePhoneNumberSid,
                status: status,
                externalReferenceId: externalReferenceId,
                includeSubAccounts: includeSubAccounts,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken,
                trustProductSid: trustProductSid
            )
        )
    }

    public func create(
        businessName: String,
        businessWebsite: String,
        notificationEmail: String,
        useCaseSummary: String,
        productionMessageSample: String,
        optInImageUrls: [String],
        optInType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.OptInType,
        messageVolume: String,
        tollfreePhoneNumberSid: String,
        useCaseCategories: [TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.UseCaseCategories]? = nil,
        customerProfileSid: String? = nil,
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
        externalReferenceId: String? = nil,
        businessRegistrationNumber: String? = nil,
        businessRegistrationAuthority: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.BusinessRegistrationAuthority? = nil,
        businessRegistrationCountry: String? = nil,
        businessType: TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create.BusinessType? = nil,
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
        try await self.contract.v1.tollfree.verifications.create(
            TwilioMessagingContracts.API.V1.Tollfree.Verifications.Request.Create(
                businessName: businessName,
                businessWebsite: businessWebsite,
                notificationEmail: notificationEmail,
                useCaseSummary: useCaseSummary,
                productionMessageSample: productionMessageSample,
                optInImageUrls: optInImageUrls,
                optInType: optInType,
                messageVolume: messageVolume,
                tollfreePhoneNumberSid: tollfreePhoneNumberSid,
                useCaseCategories: useCaseCategories,
                customerProfileSid: customerProfileSid,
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
                externalReferenceId: externalReferenceId,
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
}
