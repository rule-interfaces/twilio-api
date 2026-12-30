public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path {
    public struct V1: Sendable {
        package let contract: TwilioProxyContracts.API
    }
}

extension Twilio.Proxy.Path {
    public var v1: Twilio.Proxy.Path.V1 { .init(contract: contract) }
}
