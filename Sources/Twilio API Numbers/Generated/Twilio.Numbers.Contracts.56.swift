public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting.PortInStep {
    public struct PhoneNumberStep: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let portInRequestSid: String
        package let phoneNumberSid: String
    }
}

extension Twilio.Numbers.Path.V1.Porting.PortInStep {
    public func phoneNumber(_ phoneNumberSid: String) -> Twilio.Numbers.Path.V1.Porting.PortInStep.PhoneNumberStep {
        .init(contract: contract, portInRequestSid: portInRequestSid, phoneNumberSid: phoneNumberSid)
    }
}

extension Twilio.Numbers.Path.V1.Porting.PortInStep.PhoneNumberStep {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingPortInPhoneNumber {
        try await self.contract.v1.porting.portIn.phoneNumber.get(portInRequestSid: self.portInRequestSid, phoneNumberSid: self.phoneNumberSid)
    }

    public func delete() async throws(Twilio.Numbers.Failure) {
        try await self.contract.v1.porting.portIn.phoneNumber.delete(portInRequestSid: self.portInRequestSid, phoneNumberSid: self.phoneNumberSid)
    }
}
