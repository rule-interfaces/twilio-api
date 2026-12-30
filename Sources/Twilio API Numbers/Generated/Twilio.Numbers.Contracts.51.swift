public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting {
    public struct Configuration: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.Porting {
    public var configuration: Twilio.Numbers.Path.V1.Porting.Configuration { .init(contract: contract) }
}
