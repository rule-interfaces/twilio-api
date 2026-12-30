public import Twilio_API_Frontline_Types

extension Twilio.Frontline.Path.V1 {
    public struct Users: Sendable {
        package let contract: TwilioFrontlineContracts.API
    }
}

extension Twilio.Frontline.Path.V1 {
    public var users: Twilio.Frontline.Path.V1.Users { .init(contract: contract) }
}
