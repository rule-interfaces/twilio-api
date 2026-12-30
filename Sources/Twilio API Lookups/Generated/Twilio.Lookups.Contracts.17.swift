public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V1 {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let phoneNumber: String
    }
}

extension Twilio.Lookups.Path.V1 {
    public func phoneNumber(_ phoneNumber: String) -> Twilio.Lookups.Path.V1.PhoneNumber { .init(contract: contract, phoneNumber: phoneNumber) }
}

extension Twilio.Lookups.Path.V1.PhoneNumber {
    public func get(
        countryCode: String? = nil,
        type: [String]? = nil,
        addOns: [String]? = nil,
        addOnsData: [String: String]? = nil
    ) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.PhoneNumber {
        try await self.contract.v1.phoneNumbers.get(
            phoneNumber: self.phoneNumber,
            TwilioLookupsContracts.API.V1.PhoneNumbers.Request.GetQuery(countryCode: countryCode, type: type, addOns: addOns, addOnsData: addOnsData)
        )
    }
}
