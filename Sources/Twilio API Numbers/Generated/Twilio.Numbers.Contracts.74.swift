public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2 {
    public struct RegulatoryCompliance: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2 {
    public var regulatoryCompliance: Twilio.Numbers.Path.V2.RegulatoryCompliance { .init(contract: contract) }
}
