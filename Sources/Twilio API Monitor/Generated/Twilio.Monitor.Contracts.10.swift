public import Coder
public import IETF_RFC_3339
public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path.V1 {
    public struct Alerts: Sendable {
        package let contract: TwilioMonitorContracts.API
    }
}

extension Twilio.Monitor.Path.V1 {
    public var alerts: Twilio.Monitor.Path.V1.Alerts { .init(contract: contract) }
}

extension Twilio.Monitor.Path.V1.Alerts {
    public func list(
        logLevel: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Monitor.Failure) -> TwilioMonitorContracts.API.V1.Alerts.Reply.List {
        try await self.contract.v1.alerts.list(
            TwilioMonitorContracts.API.V1.Alerts.Request.ListQuery(logLevel: logLevel, startDate: startDate, endDate: endDate, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
