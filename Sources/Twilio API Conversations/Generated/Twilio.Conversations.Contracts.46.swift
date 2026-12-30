public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service {
    public struct User: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let userSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public func user(_ userSid: String) -> Twilio.Conversations.Path.V1.Service.User { .init(contract: contract, chatServiceSid: chatServiceSid, userSid: userSid) }
}

extension Twilio.Conversations.Path.V1.Service.User {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceUser {
        try await self.contract.v1.services.users.get(chatServiceSid: self.chatServiceSid, userSid: self.userSid)
    }

    public func update(
        friendlyName: String? = nil,
        attributes: String? = nil,
        roleSid: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Users.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceUser {
        try await self.contract.v1.services.users.update(
            chatServiceSid: self.chatServiceSid,
            userSid: self.userSid,
            TwilioConversationsContracts1.V1.Services.Users.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Users.Request.Update(friendlyName: friendlyName, attributes: attributes, roleSid: roleSid)
        )
    }

    public func delete(xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Users.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.services.users.delete(
            chatServiceSid: self.chatServiceSid,
            userSid: self.userSid,
            TwilioConversationsContracts1.V1.Services.Users.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
