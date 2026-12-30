public import Twilio_API_Trunking_Types

extension Twilio.Trunking {
    public struct Path: Sendable {
        package let contract: TwilioTrunkingContracts.API

        public init(_ api: TwilioTrunkingContracts.API) { contract = api }
    }
}
