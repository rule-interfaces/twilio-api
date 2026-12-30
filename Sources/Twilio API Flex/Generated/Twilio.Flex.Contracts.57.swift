public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Assessments: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public var assessments: Twilio.Flex.Path.V1.Insights.QualityManagement.Assessments { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Assessments {
    public func list(
        segmentId: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Reply.List {
        try await self.contract.v1.insights.qualityManagement.assessments.list(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.ListQuery(segmentId: segmentId, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        categorySid: String,
        categoryName: String,
        segmentId: String,
        agentId: String,
        offset: Double,
        metricId: String,
        metricName: String,
        answerText: String,
        answerId: String,
        questionnaireSid: String
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsAssessments {
        try await self.contract.v1.insights.qualityManagement.assessments.create(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.Create(
                categorySid: categorySid,
                categoryName: categoryName,
                segmentId: segmentId,
                agentId: agentId,
                offset: offset,
                metricId: metricId,
                metricName: metricName,
                answerText: answerText,
                answerId: answerId,
                questionnaireSid: questionnaireSid
            )
        )
    }
}
