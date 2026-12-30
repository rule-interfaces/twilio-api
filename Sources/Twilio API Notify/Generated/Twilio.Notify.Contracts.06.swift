public import Twilio_API_Notify_Types

extension Twilio.Notify {
    public struct Path: Sendable {
        package let contract: TwilioNotifyContracts.API

        public init(_ api: TwilioNotifyContracts.API) { contract = api }
    }
}
