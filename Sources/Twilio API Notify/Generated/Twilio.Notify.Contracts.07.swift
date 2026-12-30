public import Twilio_API_Notify_Types

extension Twilio.Notify.Path {
    public struct V1: Sendable {
        package let contract: TwilioNotifyContracts.API
    }
}

extension Twilio.Notify.Path {
    public var v1: Twilio.Notify.Path.V1 { .init(contract: contract) }
}
