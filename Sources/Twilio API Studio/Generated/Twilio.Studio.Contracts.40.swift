public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V2 {
    public struct Flow: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
    }
}

extension Twilio.Studio.Path.V2 {
    public func flow(_ flowSid: String) -> Twilio.Studio.Path.V2.Flow { .init(contract: contract, flowSid: flowSid) }
}

extension Twilio.Studio.Path.V2.Flow {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2Flow { try await self.contract.v2.flows.get(flowSid: self.flowSid) }

    public func update(
        status: TwilioStudioContracts.API.V2.Flows.Request.Update.Status,
        friendlyName: String? = nil,
        definition: [String: String]? = nil,
        commitMessage: String? = nil,
        authorSid: String? = nil
    ) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2Flow {
        try await self.contract.v2.flows.update(
            flowSid: self.flowSid,
            TwilioStudioContracts.API.V2.Flows.Request.Update(status: status, friendlyName: friendlyName, definition: definition, commitMessage: commitMessage, authorSid: authorSid)
        )
    }

    public func delete() async throws(Twilio.Studio.Failure) { try await self.contract.v2.flows.delete(flowSid: self.flowSid) }
}
