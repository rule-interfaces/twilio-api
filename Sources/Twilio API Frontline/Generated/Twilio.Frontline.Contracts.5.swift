public import Twilio_API_Frontline_Types

extension Twilio.Frontline.Path {
    public struct V1: Sendable {
        package let contract: TwilioFrontlineContracts.API
    }
}

extension Twilio.Frontline.Path {
    public var v1: Twilio.Frontline.Path.V1 { .init(contract: contract) }
}
