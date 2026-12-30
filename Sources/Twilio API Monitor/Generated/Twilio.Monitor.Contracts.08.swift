public import Twilio_API_Monitor_Types

extension Twilio.Monitor {
    public struct Path: Sendable {
        package let contract: TwilioMonitorContracts.API

        public init(_ api: TwilioMonitorContracts.API) { contract = api }
    }
}
