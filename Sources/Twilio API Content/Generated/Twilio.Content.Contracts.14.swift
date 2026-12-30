public import Twilio_API_Content_Types

extension Twilio.Content.Path.V1 {
    public struct ContentAndApprovals: Sendable {
        package let contract: TwilioContentContracts.API
    }
}

extension Twilio.Content.Path.V1 {
    public var contentAndApprovals: Twilio.Content.Path.V1.ContentAndApprovals { .init(contract: contract) }
}

extension Twilio.Content.Path.V1.ContentAndApprovals {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Content.Failure) -> TwilioContentContracts.API.V1.ContentAndApprovals.Reply.List {
        try await self.contract.v1.contentAndApprovals.list(TwilioContentContracts.API.V1.ContentAndApprovals.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
