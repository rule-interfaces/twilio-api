public import Coder
public import IETF_RFC_3339
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3 {
    public struct Conversations: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V3 {
    public var conversations: Twilio.Intelligence.Path.V3.Conversations { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V3.Conversations {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        createdAtBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAtAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.Status? = nil,
        channelId: String? = nil,
        channels: [TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery.Channels]? = nil,
        conversationConfigurationId: String? = nil,
        intelligenceConfigurationIds: [String]? = nil,
        operatorIds: [String]? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.Conversations.Reply.List {
        try await self.contract.v3.conversations.list(
            TwilioIntelligenceContracts.API.V3.Conversations.Request.ListQuery(
                pageSize: pageSize,
                pageToken: pageToken,
                createdAtBefore: createdAtBefore,
                createdAtAfter: createdAtAfter,
                status: status,
                channelId: channelId,
                channels: channels,
                conversationConfigurationId: conversationConfigurationId,
                intelligenceConfigurationIds: intelligenceConfigurationIds,
                operatorIds: operatorIds
            )
        )
    }
}
