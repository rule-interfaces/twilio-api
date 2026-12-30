public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers {
    public struct OutboundStep: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let reportId: String
    }
}

extension Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers {
    public func outbound(_ reportId: String) -> Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers.OutboundStep { .init(contract: contract, reportId: reportId) }
}

extension Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers.OutboundStep {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Reply.List {
        try await self.contract.v2.voice.reports.phoneNumbers.outbound.list(
            reportId: self.reportId,
            TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
