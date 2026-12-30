public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2.Batch {
    public struct Query: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path.V2.Batch {
    public var query: Twilio.Lookups.Path.V2.Batch.Query { .init(contract: contract) }
}

extension Twilio.Lookups.Path.V2.Batch.Query {
    public func create(phoneNumbers: [Twilio.Lookups.LookupBatchRequest]? = nil) async throws(Twilio.Lookups.Failure) -> TwilioLookupsContracts.API.V2.Batch.Query.Reply.Create {
        try await self.contract.v2.batch.query.create(TwilioLookupsContracts.API.V2.Batch.Query.Request.Create(phoneNumbers: phoneNumbers))
    }
}
