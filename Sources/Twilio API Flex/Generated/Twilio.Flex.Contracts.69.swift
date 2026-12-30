public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights {
    public struct Conversations: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights {
    public var conversations: Twilio.Flex.Path.V1.Insights.Conversations { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.Conversations {
    public func list(
        segmentId: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.Conversations.Reply.List {
        try await self.contract.v1.insights.conversations.list(
            TwilioFlexContracts.API.V1.Insights.Conversations.Request.ListQuery(segmentId: segmentId, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
