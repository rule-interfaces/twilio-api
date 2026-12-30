public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path.V1 {
    public struct Alert: Sendable {
        package let contract: TwilioMonitorContracts.API
        package let sid: String
    }
}

extension Twilio.Monitor.Path.V1 {
    public func alert(_ sid: String) -> Twilio.Monitor.Path.V1.Alert { .init(contract: contract, sid: sid) }
}

extension Twilio.Monitor.Path.V1.Alert {
    public func get() async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V1AlertInstance { try await self.contract.v1.alerts.get(sid: self.sid) }
}
