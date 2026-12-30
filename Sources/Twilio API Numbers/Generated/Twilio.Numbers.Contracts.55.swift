public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting.PortInStep {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let portInRequestSid: String
    }
}

extension Twilio.Numbers.Path.V1.Porting.PortInStep {
    public var phoneNumber: Twilio.Numbers.Path.V1.Porting.PortInStep.PhoneNumber { .init(contract: contract, portInRequestSid: portInRequestSid) }
}
