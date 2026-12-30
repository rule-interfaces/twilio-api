public import Twilio_API_Proxy_Types

extension Twilio.Proxy {
    public struct Path: Sendable {
        package let contract: TwilioProxyContracts.API

        public init(_ api: TwilioProxyContracts.API) { contract = api }
    }
}
