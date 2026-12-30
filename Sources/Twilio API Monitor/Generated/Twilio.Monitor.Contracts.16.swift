public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path.V2 {
    public struct Alarm: Sendable {
        package let contract: TwilioMonitorContracts.API
        package let sid: String
    }
}

extension Twilio.Monitor.Path.V2 {
    public func alarm(_ sid: String) -> Twilio.Monitor.Path.V2.Alarm { .init(contract: contract, sid: sid) }
}

extension Twilio.Monitor.Path.V2.Alarm {
    public func get() async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V2AlarmBody { try await self.contract.v2.alarms.get(sid: self.sid) }

    public func update(
        friendlyName: String,
        queryType: TwilioMonitorContracts.API.V2.Alarms.Request.Update.QueryType,
        triggerValue: Int64,
        timeWindow: TwilioMonitorContracts.API.V2.Alarms.Request.Update.TimeWindow,
        description: String,
        enabled: Bool,
        query: String? = nil,
        email: [String]? = nil,
        webhook: String? = nil,
        consoleIndicator: Bool? = nil
    ) async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V2AlarmSidRepsonse {
        try await self.contract.v2.alarms.update(
            sid: self.sid,
            TwilioMonitorContracts.API.V2.Alarms.Request.Update(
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

    public func delete() async throws(Twilio.Monitor.Failure) { try await self.contract.v2.alarms.delete(sid: self.sid) }
}
