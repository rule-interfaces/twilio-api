public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB {
    public struct Initialize: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB {
    public var initialize: Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize {
    public func create(
        endUserType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.EndUserType,
        phoneNumberType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.PhoneNumberType,
        businessIdentityType: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.BusinessIdentityType? = nil,
        businessRegistrationAuthority: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest.BusinessRegistrationAuthority? = nil,
        businessLegalName: String? = nil,
        notificationEmail: String? = nil,
        acceptedNotificationReceipt: Bool? = nil,
        businessRegistrationNumber: String? = nil,
        businessWebsiteUrl: String? = nil,
        friendlyName: String? = nil,
        authorizedRepresentative1FirstName: String? = nil,
        authorizedRepresentative1LastName: String? = nil,
        authorizedRepresentative1Phone: String? = nil,
        authorizedRepresentative1Email: String? = nil,
        authorizedRepresentative1DateOfBirth: String? = nil,
        addressStreet: String? = nil,
        addressStreetSecondary: String? = nil,
        addressCity: String? = nil,
        addressSubdivision: String? = nil,
        addressPostalCode: String? = nil,
        addressCountryCode: String? = nil,
        emergencyAddressStreet: String? = nil,
        emergencyAddressStreetSecondary: String? = nil,
        emergencyAddressCity: String? = nil,
        emergencyAddressSubdivision: String? = nil,
        emergencyAddressPostalCode: String? = nil,
        emergencyAddressCountryCode: String? = nil,
        useAddressAsEmergencyAddress: Bool? = nil,
        fileName: String? = nil,
        file: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        dateOfBirth: String? = nil,
        individualEmail: String? = nil,
        individualPhone: String? = nil,
        isIsvEmbed: Bool? = nil,
        isvRegisteringForSelfOrTenant: String? = nil,
        statusCallbackUrl: String? = nil,
        themeSetId: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.ComplianceRegistration {
        try await self.contract.v1.complianceInquiries.registration.regulatoryCompliance.gb.initialize.create(
            TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.Request.CreateRequest(
                endUserType: endUserType,
                phoneNumberType: phoneNumberType,
                businessIdentityType: businessIdentityType,
                businessRegistrationAuthority: businessRegistrationAuthority,
                businessLegalName: businessLegalName,
                notificationEmail: notificationEmail,
                acceptedNotificationReceipt: acceptedNotificationReceipt,
                businessRegistrationNumber: businessRegistrationNumber,
                businessWebsiteUrl: businessWebsiteUrl,
                friendlyName: friendlyName,
                authorizedRepresentative1FirstName: authorizedRepresentative1FirstName,
                authorizedRepresentative1LastName: authorizedRepresentative1LastName,
                authorizedRepresentative1Phone: authorizedRepresentative1Phone,
                authorizedRepresentative1Email: authorizedRepresentative1Email,
                authorizedRepresentative1DateOfBirth: authorizedRepresentative1DateOfBirth,
                addressStreet: addressStreet,
                addressStreetSecondary: addressStreetSecondary,
                addressCity: addressCity,
                addressSubdivision: addressSubdivision,
                addressPostalCode: addressPostalCode,
                addressCountryCode: addressCountryCode,
                emergencyAddressStreet: emergencyAddressStreet,
                emergencyAddressStreetSecondary: emergencyAddressStreetSecondary,
                emergencyAddressCity: emergencyAddressCity,
                emergencyAddressSubdivision: emergencyAddressSubdivision,
                emergencyAddressPostalCode: emergencyAddressPostalCode,
                emergencyAddressCountryCode: emergencyAddressCountryCode,
                useAddressAsEmergencyAddress: useAddressAsEmergencyAddress,
                fileName: fileName,
                file: file,
                firstName: firstName,
                lastName: lastName,
                dateOfBirth: dateOfBirth,
                individualEmail: individualEmail,
                individualPhone: individualPhone,
                isIsvEmbed: isIsvEmbed,
                isvRegisteringForSelfOrTenant: isvRegisteringForSelfOrTenant,
                statusCallbackUrl: statusCallbackUrl,
                themeSetId: themeSetId
            )
        )
    }
}
