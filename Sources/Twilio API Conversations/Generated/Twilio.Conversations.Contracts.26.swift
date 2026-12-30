public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct Service: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1 {
    public func service(_ chatServiceSid: String) -> Twilio.Conversations.Path.V1.Service { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service {
    public func createConversationWithParticipant(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        messagingServiceSid: String? = nil,
        attributes: String? = nil,
        state: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant.State? = nil,
        timersInactive: String? = nil,
        timersClosed: String? = nil,
        bindingsEmailAddress: String? = nil,
        bindingsEmailName: String? = nil,
        participant: [String]? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationWithParticipants {
        try await self.contract.v1.services.createConversationWithParticipant(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant(
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                messagingServiceSid: messagingServiceSid,
                attributes: attributes,
                state: state,
                timersInactive: timersInactive,
                timersClosed: timersClosed,
                bindingsEmailAddress: bindingsEmailAddress,
                bindingsEmailName: bindingsEmailName,
                participant: participant
            )
        ).body
    }

    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Service { try await self.contract.v1.services.get(chatServiceSid: self.chatServiceSid) }

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v1.services.delete(chatServiceSid: self.chatServiceSid) }

    public func createConversationWithParticipantReply(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        messagingServiceSid: String? = nil,
        attributes: String? = nil,
        state: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant.State? = nil,
        timersInactive: String? = nil,
        timersClosed: String? = nil,
        bindingsEmailAddress: String? = nil,
        bindingsEmailName: String? = nil,
        participant: [String]? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Conversations.V1ServiceConversationWithParticipants> {
        try await self.contract.v1.services.createConversationWithParticipant(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipantHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Request.CreateConversationWithParticipant(
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                messagingServiceSid: messagingServiceSid,
                attributes: attributes,
                state: state,
                timersInactive: timersInactive,
                timersClosed: timersClosed,
                bindingsEmailAddress: bindingsEmailAddress,
                bindingsEmailName: bindingsEmailName,
                participant: participant
            )
        )
    }
}
