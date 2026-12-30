public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow.Engagement {
    public struct Context: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let engagementSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow.Engagement {
    public var context: Twilio.Studio.Path.V1.Flow.Engagement.Context { .init(contract: contract, flowSid: flowSid, engagementSid: engagementSid) }
}

extension Twilio.Studio.Path.V1.Flow.Engagement.Context {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowEngagementContext {
        try await self.contract.v1.flows.engagements.context.get(flowSid: self.flowSid, engagementSid: self.engagementSid)
    }
}
