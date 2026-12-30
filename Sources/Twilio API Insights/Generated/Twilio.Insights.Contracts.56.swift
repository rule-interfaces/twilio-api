public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers {
    public struct Outbound: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers {
    public var outbound: Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers.Outbound { .init(contract: contract) }
}

extension Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers.Outbound {
    public func create(
        timeRange: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.Create.TimeRange? = nil,
        filters: [Twilio.Insights.PhoneNumberReportFilter]? = nil,
        size: Int64? = nil
    ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V2CreateReportResponse {
        try await self.contract.v2.voice.reports.phoneNumbers.outbound.create(
            TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Request.Create(timeRange: timeRange, filters: filters, size: size)
        )
    }
}
