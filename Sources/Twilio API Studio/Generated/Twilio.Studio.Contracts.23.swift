public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1 {
    public struct Flows: Sendable {
        package let contract: TwilioStudioContracts.API
    }
}

extension Twilio.Studio.Path.V1 {
    public var flows: Twilio.Studio.Path.V1.Flows { .init(contract: contract) }
}

extension Twilio.Studio.Path.V1.Flows {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V1.Flows.Reply.List {
        try await self.contract.v1.flows.list(TwilioStudioContracts.API.V1.Flows.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
