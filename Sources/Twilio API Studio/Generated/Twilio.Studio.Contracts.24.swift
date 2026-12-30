public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1 {
    public struct Flow: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
    }
}

extension Twilio.Studio.Path.V1 {
    public func flow(_ flowSid: String) -> Twilio.Studio.Path.V1.Flow { .init(contract: contract, flowSid: flowSid) }
}

extension Twilio.Studio.Path.V1.Flow {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1Flow { try await self.contract.v1.flows.get(flowSid: self.flowSid) }

    public func delete() async throws(Twilio.Studio.Failure) { try await self.contract.v1.flows.delete(flowSid: self.flowSid) }
}
