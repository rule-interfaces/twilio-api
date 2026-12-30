public import Twilio_API_Content_Types

extension Twilio.Content.Path.V1 {
    public struct ContentStep: Sendable {
        package let contract: TwilioContentContracts.API
        package let contentSid: String
    }
}

extension Twilio.Content.Path.V1 {
    public func content(_ contentSid: String) -> Twilio.Content.Path.V1.ContentStep { .init(contract: contract, contentSid: contentSid) }
}

extension Twilio.Content.Path.V1.ContentStep {
    public func get() async throws(Twilio.Content.Failure) -> Twilio.Content.Content { try await self.contract.v1.content.get(contentSid: self.contentSid) }

    public func update(
        types: Twilio.Content.Types,
        friendlyName: String? = nil,
        variables: [String: String]? = nil,
        language: String? = nil
    ) async throws(Twilio.Content.Failure) -> Twilio.Content.Content {
        try await self.contract.v1.content.update(
            contentSid: self.contentSid,
            TwilioContentContracts.API.V1.Content.Request.Update(types: types, friendlyName: friendlyName, variables: variables, language: language)
        )
    }

    public func delete() async throws(Twilio.Content.Failure) { try await self.contract.v1.content.delete(contentSid: self.contentSid) }
}
