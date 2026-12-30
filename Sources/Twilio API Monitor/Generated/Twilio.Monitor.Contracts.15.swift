public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path.V2 {
    public struct Alarms: Sendable {
        package let contract: TwilioMonitorContracts.API
    }
}

extension Twilio.Monitor.Path.V2 {
    public var alarms: Twilio.Monitor.Path.V2.Alarms { .init(contract: contract) }
}

extension Twilio.Monitor.Path.V2.Alarms {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        sortOrder: TwilioMonitorContracts.API.V2.Alarms.Request.ListQuery.SortOrder? = nil
    ) async throws(Twilio.Monitor.Failure) -> TwilioMonitorContracts.API.V2.Alarms.Reply.List {
        try await self.contract.v2.alarms.list(TwilioMonitorContracts.API.V2.Alarms.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken, sortOrder: sortOrder))
    }

    public func create(
        friendlyName: String,
        queryType: TwilioMonitorContracts.API.V2.Alarms.Request.Create.QueryType,
        triggerValue: Int64,
        timeWindow: TwilioMonitorContracts.API.V2.Alarms.Request.Create.TimeWindow,
        description: String,
        enabled: Bool,
        query: String? = nil,
        email: [String]? = nil,
        webhook: String? = nil,
        consoleIndicator: Bool? = nil
    ) async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V2AlarmSidRepsonse {
        try await self.contract.v2.alarms.create(
            TwilioMonitorContracts.API.V2.Alarms.Request.Create(
                friendlyName: friendlyName,
                queryType: queryType,
                triggerValue: triggerValue,
                timeWindow: timeWindow,
                description: description,
                enabled: enabled,
                query: query,
                email: email,
                webhook: webhook,
                consoleIndicator: consoleIndicator
            )
        )
    }
}
