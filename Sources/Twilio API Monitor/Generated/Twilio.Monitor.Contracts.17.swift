public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path.V2.Alarm {
    public struct Status: Sendable {
        package let contract: TwilioMonitorContracts.API
        package let sid: String
    }
}

extension Twilio.Monitor.Path.V2.Alarm {
    public var status: Twilio.Monitor.Path.V2.Alarm.Status { .init(contract: contract, sid: sid) }
}

extension Twilio.Monitor.Path.V2.Alarm.Status {
    public func update(enabled: Bool) async throws(Twilio.Monitor.Failure) {
        try await self.contract.v2.alarms.status.update(sid: self.sid, TwilioMonitorContracts.API.V2.Alarms.Status.Request.Update(enabled: enabled))
    }
}
