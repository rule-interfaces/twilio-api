public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow {
    public struct Engagement: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let engagementSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow {
    public func engagement(_ engagementSid: String) -> Twilio.Studio.Path.V1.Flow.Engagement { .init(contract: contract, flowSid: flowSid, engagementSid: engagementSid) }
}

extension Twilio.Studio.Path.V1.Flow.Engagement {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowEngagement {
        try await self.contract.v1.flows.engagements.get(flowSid: self.flowSid, engagementSid: self.engagementSid)
    }

    public func delete() async throws(Twilio.Studio.Failure) { try await self.contract.v1.flows.engagements.delete(flowSid: self.flowSid, engagementSid: self.engagementSid) }
}
