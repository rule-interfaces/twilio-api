public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights {
    public struct Segments: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights {
    public var segments: Twilio.Flex.Path.V1.Insights.Segments { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.Segments {
    public func list(
        segmentId: String? = nil,
        reservationId: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.Segments.Reply.List {
        try await self.contract.v1.insights.segments.list(
            TwilioFlexContracts.API.V1.Insights.Segments.Request.ListQuery(segmentId: segmentId, reservationId: reservationId, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
