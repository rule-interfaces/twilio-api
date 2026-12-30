public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting.Portability {
    public struct PhoneNumberStep: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let phoneNumber: String
    }
}

extension Twilio.Numbers.Path.V1.Porting.Portability {
    public func phoneNumber(_ phoneNumber: String) -> Twilio.Numbers.Path.V1.Porting.Portability.PhoneNumberStep { .init(contract: contract, phoneNumber: phoneNumber) }
}

extension Twilio.Numbers.Path.V1.Porting.Portability.PhoneNumberStep {
    public func get(targetAccountSid: String? = nil, addressSid: String? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingPortability {
        try await self.contract.v1.porting.portability.phoneNumber.get(
            phoneNumber: self.phoneNumber,
            TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber.Request.GetQuery(targetAccountSid: targetAccountSid, addressSid: addressSid)
        )
    }
}
