public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.HostedNumber.Orders {
    public struct BulkStep: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let bulkHostingSid: String
    }
}

extension Twilio.Numbers.Path.V2.HostedNumber.Orders {
    public func bulk(_ bulkHostingSid: String) -> Twilio.Numbers.Path.V2.HostedNumber.Orders.BulkStep { .init(contract: contract, bulkHostingSid: bulkHostingSid) }
}

extension Twilio.Numbers.Path.V2.HostedNumber.Orders.BulkStep {
    public func get(orderStatus: String? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2BulkHostedNumberOrder {
        try await self.contract.v2.hostedNumber.orders.bulk.get(bulkHostingSid: self.bulkHostingSid, TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Request.GetQuery(orderStatus: orderStatus))
    }
}
