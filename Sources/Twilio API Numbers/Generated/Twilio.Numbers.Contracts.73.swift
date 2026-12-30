public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.HostedNumber {
    public struct Order: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.HostedNumber {
    public func order(_ sid: String) -> Twilio.Numbers.Path.V2.HostedNumber.Order { .init(contract: contract, sid: sid) }
}

extension Twilio.Numbers.Path.V2.HostedNumber.Order {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2HostedNumberOrder { try await self.contract.v2.hostedNumber.orders.get(sid: self.sid) }

    public func update(
        status: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Update.Status,
        verificationCallDelay: Int64? = nil,
        verificationCallExtension: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2HostedNumberOrder {
        try await self.contract.v2.hostedNumber.orders.update(
            sid: self.sid,
            TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Update(status: status, verificationCallDelay: verificationCallDelay, verificationCallExtension: verificationCallExtension)
        )
    }

    public func delete() async throws(Twilio.Numbers.Failure) { try await self.contract.v2.hostedNumber.orders.delete(sid: self.sid) }
}
