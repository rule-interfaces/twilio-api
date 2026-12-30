public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path {
    public struct V2: Sendable {
        package let contract: TwilioMonitorContracts.API
    }
}

extension Twilio.Monitor.Path {
    public var v2: Twilio.Monitor.Path.V2 { .init(contract: contract) }
}
