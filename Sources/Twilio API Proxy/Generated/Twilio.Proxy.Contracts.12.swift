public import Coder
public import IETF_RFC_3986
public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1 {
    public struct Service: Sendable {
        package let contract: TwilioProxyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Proxy.Path.V1 {
    public func service(_ serviceSid: String) -> Twilio.Proxy.Path.V1.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Proxy.Path.V1.Service {
    public func get() async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.Service { try await self.contract.v1.services.get(serviceSid: self.serviceSid) }

    public func update(
        uniqueName: String? = nil,
        defaultTtl: Int64? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        geoMatchLevel: TwilioProxyContracts.API.V1.Services.Request.Update.GeoMatchLevel? = nil,
        numberSelectionBehavior: TwilioProxyContracts.API.V1.Services.Request.Update.NumberSelectionBehavior? = nil,
        interceptCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        outOfSessionCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        chatInstanceSid: String? = nil
    ) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.Service {
        try await self.contract.v1.services.update(
            serviceSid: self.serviceSid,
            TwilioProxyContracts.API.V1.Services.Request.Update(
                uniqueName: uniqueName,
                defaultTtl: defaultTtl,
                callbackUrl: callbackUrl,
                geoMatchLevel: geoMatchLevel,
                numberSelectionBehavior: numberSelectionBehavior,
                interceptCallbackUrl: interceptCallbackUrl,
                outOfSessionCallbackUrl: outOfSessionCallbackUrl,
                chatInstanceSid: chatInstanceSid
            )
        )
    }

    public func delete() async throws(Twilio.Proxy.Failure) { try await self.contract.v1.services.delete(serviceSid: self.serviceSid) }
}
