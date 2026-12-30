public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2 {
    public struct Jobs: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path.V2 {
    public var jobs: Twilio.Lookups.Path.V2.Jobs { .init(contract: contract) }
}

extension Twilio.Lookups.Path.V2.Jobs {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Lookups.Failure) -> TwilioLookupsContracts.API.V2.Jobs.Reply.List {
        try await self.contract.v2.jobs.list(TwilioLookupsContracts.API.V2.Jobs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        friendlyName: String? = nil,
        description: String? = nil,
        thresholds: Twilio.Lookups.JobThresholds? = nil
    ) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.LookupJobResponse {
        try await self.contract.v2.jobs.create(TwilioLookupsContracts.API.V2.Jobs.Request.Create(friendlyName: friendlyName, description: description, thresholds: thresholds))
    }
}
