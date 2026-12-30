public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V2.Flow {
    public struct TestUsers: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
    }
}

extension Twilio.Studio.Path.V2.Flow {
    public var testUsers: Twilio.Studio.Path.V2.Flow.TestUsers { .init(contract: contract, flowSid: flowSid) }
}

extension Twilio.Studio.Path.V2.Flow.TestUsers {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowTestUser { try await self.contract.v2.flows.testUsers.get(flowSid: self.flowSid) }

    public func update(testUsers: [String]) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowTestUser {
        try await self.contract.v2.flows.testUsers.update(flowSid: self.flowSid, TwilioStudioContracts.API.V2.Flows.TestUsers.Request.Update(testUsers: testUsers))
    }
}
