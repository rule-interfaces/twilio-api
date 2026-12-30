public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2 {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let phoneNumber: String
    }
}

extension Twilio.Lookups.Path.V2 {
    public func phoneNumber(_ phoneNumber: String) -> Twilio.Lookups.Path.V2.PhoneNumber { .init(contract: contract, phoneNumber: phoneNumber) }
}

extension Twilio.Lookups.Path.V2.PhoneNumber {
    public func get(
        fields: String? = nil,
        countryCode: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        addressLine1: String? = nil,
        addressLine2: String? = nil,
        city: String? = nil,
        state: String? = nil,
        postalCode: String? = nil,
        addressCountryCode: String? = nil,
        nationalId: String? = nil,
        dateOfBirth: String? = nil,
        lastVerifiedDate: String? = nil,
        verificationSid: String? = nil,
        partnerSubId: String? = nil
    ) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.LookupResponse {
        try await self.contract.v2.phoneNumbers.get(
            phoneNumber: self.phoneNumber,
            TwilioLookupsContracts.API.V2.PhoneNumbers.Request.GetQuery(
                fields: fields,
                countryCode: countryCode,
                firstName: firstName,
                lastName: lastName,
                addressLine1: addressLine1,
                addressLine2: addressLine2,
                city: city,
                state: state,
                postalCode: postalCode,
                addressCountryCode: addressCountryCode,
                nationalId: nationalId,
                dateOfBirth: dateOfBirth,
                lastVerifiedDate: lastVerifiedDate,
                verificationSid: verificationSid,
                partnerSubId: partnerSubId
            )
        )
    }
}
