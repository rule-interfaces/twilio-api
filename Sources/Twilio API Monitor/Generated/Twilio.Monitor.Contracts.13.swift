public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path.V1 {
    public struct Event: Sendable {
        package let contract: TwilioMonitorContracts.API
        package let sid: String
    }
}

extension Twilio.Monitor.Path.V1 {
    public func event(_ sid: String) -> Twilio.Monitor.Path.V1.Event { .init(contract: contract, sid: sid) }
}

extension Twilio.Monitor.Path.V1.Event {
    public func get() async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V1Event { try await self.contract.v1.events.get(sid: self.sid) }
}
