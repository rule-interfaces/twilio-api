public import JSON
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.HostedNumber {
    public struct Eligibility: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.HostedNumber {
    public var eligibility: Twilio.Numbers.Path.V1.HostedNumber.Eligibility { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.HostedNumber.Eligibility {
    public func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1Eligibility { try await self.contract.v1.hostedNumber.eligibility.create(request) }
}
