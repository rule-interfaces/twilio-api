public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V2 {
    public struct Flows: Sendable {
        package let contract: TwilioStudioContracts.API
    }
}

extension Twilio.Studio.Path.V2 {
    public var flows: Twilio.Studio.Path.V2.Flows { .init(contract: contract) }
}

extension Twilio.Studio.Path.V2.Flows {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V2.Flows.Reply.List {
        try await self.contract.v2.flows.list(TwilioStudioContracts.API.V2.Flows.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String,
        status: TwilioStudioContracts.API.V2.Flows.Request.Create.Status,
        definition: [String: String],
        commitMessage: String? = nil,
        authorSid: String? = nil
    ) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2Flow {
        try await self.contract.v2.flows.create(
            TwilioStudioContracts.API.V2.Flows.Request.Create(friendlyName: friendlyName, status: status, definition: definition, commitMessage: commitMessage, authorSid: authorSid)
        )
    }
}
