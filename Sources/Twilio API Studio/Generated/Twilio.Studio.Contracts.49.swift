public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V2.Flow {
    public struct Revision: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let revision: String
    }
}

extension Twilio.Studio.Path.V2.Flow {
    public func revision(_ revision: String) -> Twilio.Studio.Path.V2.Flow.Revision { .init(contract: contract, flowSid: flowSid, revision: revision) }
}

extension Twilio.Studio.Path.V2.Flow.Revision {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowRevision { try await self.contract.v2.flows.revisions.get(flowSid: self.flowSid, revision: self.revision) }
}
