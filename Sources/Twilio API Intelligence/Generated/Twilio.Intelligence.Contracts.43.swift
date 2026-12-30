public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Service {
    public struct Operator: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let serviceSid: String
        package let operatorSid: String
    }
}

extension Twilio.Intelligence.Path.V2.Service {
    public func `operator`(_ operatorSid: String) -> Twilio.Intelligence.Path.V2.Service.Operator { .init(contract: contract, serviceSid: serviceSid, operatorSid: operatorSid) }
}

extension Twilio.Intelligence.Path.V2.Service.Operator {
    public func create() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.OperatorAttachment {
        try await self.contract.v2.services.operators.create(serviceSid: self.serviceSid, operatorSid: self.operatorSid)
    }

    public func delete() async throws(Twilio.Intelligence.Failure) { try await self.contract.v2.services.operators.delete(serviceSid: self.serviceSid, operatorSid: self.operatorSid) }
}
