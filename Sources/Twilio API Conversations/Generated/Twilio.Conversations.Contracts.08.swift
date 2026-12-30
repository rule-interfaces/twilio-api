public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct Conversations: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1 {
    public var conversations: Twilio.Conversations.Path.V1.Conversations { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.Conversations {
    public func list(
        startDate: String? = nil,
        endDate: String? = nil,
        state: TwilioConversationsContracts1.V1.Conversations.Request.ListQuery.State? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Conversations.Reply.List {
        try await self.contract.v1.conversations.list(
            TwilioConversationsContracts1.V1.Conversations.Request.ListQuery(startDate: startDate, endDate: endDate, state: state, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        messagingServiceSid: String? = nil,
        attributes: String? = nil,
        state: TwilioConversationsContracts1.V1.Conversations.Request.Create.State? = nil,
        timersInactive: String? = nil,
        timersClosed: String? = nil,
        bindingsEmailAddress: String? = nil,
        bindingsEmailName: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Conversations.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Conversation {
        try await self.contract.v1.conversations.create(
            TwilioConversationsContracts1.V1.Conversations.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Conversations.Request.Create(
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
                bindingsEmailName: bindingsEmailName
            )
        )
    }
}
