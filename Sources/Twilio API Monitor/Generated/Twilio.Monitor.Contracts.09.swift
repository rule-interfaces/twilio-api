public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path {
    public struct V1: Sendable {
        package let contract: TwilioMonitorContracts.API
    }
}

extension Twilio.Monitor.Path {
    public var v1: Twilio.Monitor.Path.V1 { .init(contract: contract) }
}
