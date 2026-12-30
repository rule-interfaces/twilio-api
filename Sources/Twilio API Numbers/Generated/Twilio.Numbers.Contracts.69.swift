public import JSON
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.HostedNumber.Orders {
    public struct Bulk: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.HostedNumber.Orders {
    public var bulk: Twilio.Numbers.Path.V2.HostedNumber.Orders.Bulk { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.HostedNumber.Orders.Bulk {
    public func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2BulkHostedNumberOrder { try await self.contract.v2.hostedNumber.orders.bulk.create(request) }
}
