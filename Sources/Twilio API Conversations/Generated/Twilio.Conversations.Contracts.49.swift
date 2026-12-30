public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct User: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let userSid: String
    }
}

extension Twilio.Conversations.Path.V1 {
    public func user(_ userSid: String) -> Twilio.Conversations.Path.V1.User { .init(contract: contract, userSid: userSid) }
}

extension Twilio.Conversations.Path.V1.User {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1User { try await self.contract.v1.users.get(userSid: self.userSid) }

    public func update(
        friendlyName: String? = nil,
        attributes: String? = nil,
        roleSid: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Users.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1User {
        try await self.contract.v1.users.update(
            userSid: self.userSid,
            TwilioConversationsContracts1.V1.Users.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Users.Request.Update(friendlyName: friendlyName, attributes: attributes, roleSid: roleSid)
        )
    }

    public func delete(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Users.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.users.delete(userSid: self.userSid, TwilioConversationsContracts1.V1.Users.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled))
    }
}
