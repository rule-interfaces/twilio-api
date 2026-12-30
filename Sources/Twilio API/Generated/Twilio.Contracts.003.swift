public import Twilio

extension Twilio {
    public struct Path: Sendable {
        package let contract: TwilioContracts.API

        public init(_ api: TwilioContracts.API) { contract = api }
    }
}
