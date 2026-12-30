public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Service {
    public struct Operators: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Intelligence.Path.V2.Service {
    public var operators: Twilio.Intelligence.Path.V2.Service.Operators { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Intelligence.Path.V2.Service.Operators {
    public func get() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.OperatorAttachments { try await self.contract.v2.services.operators.get(serviceSid: self.serviceSid) }
}
