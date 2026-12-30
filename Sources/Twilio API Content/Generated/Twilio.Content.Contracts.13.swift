public import Twilio_API_Content_Types

extension Twilio.Content.Path.V1 {
    public struct Content: Sendable {
        package let contract: TwilioContentContracts.API
    }
}

extension Twilio.Content.Path.V1 {
    public var content: Twilio.Content.Path.V1.Content { .init(contract: contract) }
}

extension Twilio.Content.Path.V1.Content {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Content.Failure) -> TwilioContentContracts.API.V1.Content.Reply.List {
        try await self.contract.v1.content.list(TwilioContentContracts.API.V1.Content.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(language: String, types: Twilio.Content.Types, friendlyName: String? = nil, variables: [String: String]? = nil) async throws(Twilio.Content.Failure) -> Twilio.Content.Content {
        try await self.contract.v1.content.create(TwilioContentContracts.API.V1.Content.Request.Create(language: language, types: types, friendlyName: friendlyName, variables: variables))
    }
}
