public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.SafeList {
    public struct Numbers: Sendable {
        package let contract: TwilioVerifyContracts.API
    }
}

extension Twilio.Verify.Path.V2.SafeList {
    public var numbers: Twilio.Verify.Path.V2.SafeList.Numbers { .init(contract: contract) }
}

extension Twilio.Verify.Path.V2.SafeList.Numbers {
    public func create(phoneNumber: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.Safelist {
        try await self.contract.v2.safeList.numbers.create(TwilioVerifyContracts.API.V2.SafeList.Numbers.Request.Create(phoneNumber: phoneNumber))
    }
}
