public import Twilio_API_Content_Types

extension Twilio.Content.Path.V1 {
    public struct LegacyContent: Sendable {
        package let contract: TwilioContentContracts.API
    }
}

extension Twilio.Content.Path.V1 {
    public var legacyContent: Twilio.Content.Path.V1.LegacyContent { .init(contract: contract) }
}

extension Twilio.Content.Path.V1.LegacyContent {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Content.Failure) -> TwilioContentContracts.API.V1.LegacyContent.Reply.List {
        try await self.contract.v1.legacyContent.list(TwilioContentContracts.API.V1.LegacyContent.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
