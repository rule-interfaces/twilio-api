public import Coder
public import Email
public import IETF_RFC_3986
public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct A2PBrandRegistrations: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var a2PBrandRegistrations: Twilio.Trusthub.Path.V1.A2PBrandRegistrations { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.A2PBrandRegistrations {
    public func create(
        brandType: TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request.Create.BrandType,
        notificationEmail: Coder::Coder.Text<Email::Email.Address>,
        themeSetId: String? = nil,
        friendlyName: String? = nil,
        businessName: String? = nil,
        businessRegistrationAuthority: String? = nil,
        businessRegistrationNumber: String? = nil,
        businessIndustry: String? = nil,
        businessWebsite: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        businessType: String? = nil,
        businessStockSymbol: String? = nil,
        businessStockExchange: String? = nil,
        businessTaxExemptStatus: String? = nil,
        brandExternalVettingToken: String? = nil,
        businessStreetAddress: String? = nil,
        businessStreetAddress2: String? = nil,
        businessCity: String? = nil,
        businessStateProvinceRegion: String? = nil,
        businessPostalCode: String? = nil,
        businessCountry: String? = nil,
        businessContactFirstName: String? = nil,
        businessContactLastName: String? = nil,
        businessContactEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        businessContactPhone: String? = nil,
        authorizedContactVerificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        authorizedContactMobilePhoneNumberE164: String? = nil,
        isTest: Bool? = nil,
        skipAutomaticSecVet: Bool? = nil
    ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.A2pEmbeddedSession {
        try await self.contract.v1.a2PBrandRegistrations.create(
            TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Request.Create(
                brandType: brandType,
                notificationEmail: notificationEmail,
                themeSetId: themeSetId,
                friendlyName: friendlyName,
                businessName: businessName,
                businessRegistrationAuthority: businessRegistrationAuthority,
                businessRegistrationNumber: businessRegistrationNumber,
                businessIndustry: businessIndustry,
                businessWebsite: businessWebsite,
                businessType: businessType,
                businessStockSymbol: businessStockSymbol,
                businessStockExchange: businessStockExchange,
                businessTaxExemptStatus: businessTaxExemptStatus,
                brandExternalVettingToken: brandExternalVettingToken,
                businessStreetAddress: businessStreetAddress,
                businessStreetAddress2: businessStreetAddress2,
                businessCity: businessCity,
                businessStateProvinceRegion: businessStateProvinceRegion,
                businessPostalCode: businessPostalCode,
                businessCountry: businessCountry,
                businessContactFirstName: businessContactFirstName,
                businessContactLastName: businessContactLastName,
                businessContactEmail: businessContactEmail,
                businessContactPhone: businessContactPhone,
                authorizedContactVerificationEmail: authorizedContactVerificationEmail,
                authorizedContactMobilePhoneNumberE164: authorizedContactMobilePhoneNumberE164,
                isTest: isTest,
                skipAutomaticSecVet: skipAutomaticSecVet
            )
        )
    }
}
