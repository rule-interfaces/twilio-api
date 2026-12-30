public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Assessment: Sendable {
        package let contract: TwilioFlexContracts.API
        package let assessmentSid: String
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public func assessment(_ assessmentSid: String) -> Twilio.Flex.Path.V1.Insights.QualityManagement.Assessment { .init(contract: contract, assessmentSid: assessmentSid) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Assessment {
    public func update(offset: Double, answerText: String, answerId: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsAssessments {
        try await self.contract.v1.insights.qualityManagement.assessments.update(
            assessmentSid: self.assessmentSid,
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.Update(offset: offset, answerText: answerText, answerId: answerId)
        )
    }
}
