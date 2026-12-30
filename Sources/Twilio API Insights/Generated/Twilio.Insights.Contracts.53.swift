public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V2.Voice {
    public struct Reports: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V2.Voice {
    public var reports: Twilio.Insights.Path.V2.Voice.Reports { .init(contract: contract) }
}

extension Twilio.Insights.Path.V2.Voice.Reports {
    public func create(
        timeRange: TwilioInsightsContracts.API.V2.Voice.Reports.Request.Create.TimeRange? = nil,
        filters: [Twilio.Insights.ReportFilter]? = nil
    ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V2CreateReportResponse {
        try await self.contract.v2.voice.reports.create(TwilioInsightsContracts.API.V2.Voice.Reports.Request.Create(timeRange: timeRange, filters: filters))
    }
}
