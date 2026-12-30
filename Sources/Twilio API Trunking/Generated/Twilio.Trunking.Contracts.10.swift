public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path {
    public struct V1: Sendable {
        package let contract: TwilioTrunkingContracts.API
    }
}

extension Twilio.Trunking.Path {
    public var v1: Twilio.Trunking.Path.V1 { .init(contract: contract) }
}
