public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Assessments {
    public struct Comments: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Assessments {
    public var comments: Twilio.Flex.Path.V1.Insights.QualityManagement.Assessments.Comments { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Assessments.Comments {
    public func list(
        segmentId: String? = nil,
        agentId: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Reply.List {
        try await self.contract.v1.insights.qualityManagement.assessments.comments.list(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Request.ListQuery(segmentId: segmentId, agentId: agentId, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        categoryId: String,
        categoryName: String,
        comment: String,
        segmentId: String,
        agentId: String,
        offset: Double
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsAssessmentsComment {
        try await self.contract.v1.insights.qualityManagement.assessments.comments.create(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Request.Create(
                categoryId: categoryId,
                categoryName: categoryName,
                comment: comment,
                segmentId: segmentId,
                agentId: agentId,
                offset: offset
            )
        )
    }
}
