public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct ConversationWithParticipants: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1 {
    public var conversationWithParticipants: Twilio.Conversations.Path.V1.ConversationWithParticipants { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.ConversationWithParticipants {
    public func create(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        messagingServiceSid: String? = nil,
        attributes: String? = nil,
        state: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create.State? = nil,
        timersInactive: String? = nil,
        timersClosed: String? = nil,
        bindingsEmailAddress: String? = nil,
        bindingsEmailName: String? = nil,
        participant: [String]? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationWithParticipants {
        try await self.contract.v1.conversationWithParticipants.create(
            TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create(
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

    public func createReply(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        messagingServiceSid: String? = nil,
        attributes: String? = nil,
        state: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create.State? = nil,
        timersInactive: String? = nil,
        timersClosed: String? = nil,
        bindingsEmailAddress: String? = nil,
        bindingsEmailName: String? = nil,
        participant: [String]? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Conversations.V1ConversationWithParticipants> {
        try await self.contract.v1.conversationWithParticipants.create(
            TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.ConversationWithParticipants.Request.Create(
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
