public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.HostedNumber.Eligibility {
    public struct BulkStep: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let requestId: String
    }
}

extension Twilio.Numbers.Path.V1.HostedNumber.Eligibility {
    public func bulk(_ requestId: String) -> Twilio.Numbers.Path.V1.HostedNumber.Eligibility.BulkStep { .init(contract: contract, requestId: requestId) }
}

extension Twilio.Numbers.Path.V1.HostedNumber.Eligibility.BulkStep {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1BulkEligibility { try await self.contract.v1.hostedNumber.eligibility.bulk.get(requestId: self.requestId) }
}
