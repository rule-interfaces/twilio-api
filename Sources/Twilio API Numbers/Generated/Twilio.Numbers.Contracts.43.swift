public import JSON
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.HostedNumber.Eligibility {
    public struct Bulk: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.HostedNumber.Eligibility {
    public var bulk: Twilio.Numbers.Path.V1.HostedNumber.Eligibility.Bulk { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.HostedNumber.Eligibility.Bulk {
    public func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1BulkEligibility { try await self.contract.v1.hostedNumber.eligibility.bulk.create(request) }
}
