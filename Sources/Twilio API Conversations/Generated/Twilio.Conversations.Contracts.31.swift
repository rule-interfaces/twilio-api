public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service {
    public struct Conversations: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public var conversations: Twilio.Conversations.Path.V1.Service.Conversations { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service.Conversations {
    public func list(
        startDate: String? = nil,
        endDate: String? = nil,
        state: TwilioConversationsContracts1.V1.Services.Conversations.Request.ListQuery.State? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Reply.List {
        try await self.contract.v1.services.conversations.list(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Request.ListQuery(startDate: startDate, endDate: endDate, state: state, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        attributes: String? = nil,
        messagingServiceSid: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        state: TwilioConversationsContracts1.V1.Services.Conversations.Request.Create.State? = nil,
        timersInactive: String? = nil,
        timersClosed: String? = nil,
        bindingsEmailAddress: String? = nil,
        bindingsEmailName: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversation {
        try await self.contract.v1.services.conversations.create(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Conversations.Request.Create(
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                attributes: attributes,
                messagingServiceSid: messagingServiceSid,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                state: state,
                timersInactive: timersInactive,
                timersClosed: timersClosed,
                bindingsEmailAddress: bindingsEmailAddress,
                bindingsEmailName: bindingsEmailName
            )
        )
    }
}
