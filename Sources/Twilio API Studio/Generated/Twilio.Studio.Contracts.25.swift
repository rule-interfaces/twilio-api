public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow {
    public struct Engagements: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow {
    public var engagements: Twilio.Studio.Path.V1.Flow.Engagements { .init(contract: contract, flowSid: flowSid) }
}

extension Twilio.Studio.Path.V1.Flow.Engagements {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V1.Flows.Engagements.Reply.List {
        try await self.contract.v1.flows.engagements.list(flowSid: self.flowSid, TwilioStudioContracts.API.V1.Flows.Engagements.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(to: String, from: String, parameters: [String: String]? = nil) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowEngagement {
        try await self.contract.v1.flows.engagements.create(flowSid: self.flowSid, TwilioStudioContracts.API.V1.Flows.Engagements.Request.Create(to: to, from: from, parameters: parameters))
    }
}
