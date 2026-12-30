public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.SafeList {
    public struct Number: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let phoneNumber: String
    }
}

extension Twilio.Verify.Path.V2.SafeList {
    public func number(_ phoneNumber: String) -> Twilio.Verify.Path.V2.SafeList.Number { .init(contract: contract, phoneNumber: phoneNumber) }
}

extension Twilio.Verify.Path.V2.SafeList.Number {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.Safelist { try await self.contract.v2.safeList.numbers.get(phoneNumber: self.phoneNumber) }

    public func delete() async throws(Twilio.Verify.Failure) { try await self.contract.v2.safeList.numbers.delete(phoneNumber: self.phoneNumber) }
}
