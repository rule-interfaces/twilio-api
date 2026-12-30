public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V2.Flow {
    public struct Revisions: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
    }
}

extension Twilio.Studio.Path.V2.Flow {
    public var revisions: Twilio.Studio.Path.V2.Flow.Revisions { .init(contract: contract, flowSid: flowSid) }
}

extension Twilio.Studio.Path.V2.Flow.Revisions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V2.Flows.Revisions.Reply.List {
        try await self.contract.v2.flows.revisions.list(flowSid: self.flowSid, TwilioStudioContracts.API.V2.Flows.Revisions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
