public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V2.Voice {
    public struct Report: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let reportId: String
    }
}

extension Twilio.Insights.Path.V2.Voice {
    public func report(_ reportId: String) -> Twilio.Insights.Path.V2.Voice.Report { .init(contract: contract, reportId: reportId) }
}

extension Twilio.Insights.Path.V2.Voice.Report {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.V2AccountReport { try await self.contract.v2.voice.reports.get(reportId: self.reportId) }
}
