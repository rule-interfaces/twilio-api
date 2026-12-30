public import Coder
public import IETF_RFC_3986
public import Twilio_API_Proxy_Types

extension Twilio.Proxy.Path.V1 {
    public struct Services: Sendable {
        package let contract: TwilioProxyContracts.API
    }
}

extension Twilio.Proxy.Path.V1 {
    public var services: Twilio.Proxy.Path.V1.Services { .init(contract: contract) }
}

extension Twilio.Proxy.Path.V1.Services {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Proxy.Failure) -> TwilioProxyContracts.API.V1.Services.Reply.List {
        try await self.contract.v1.services.list(TwilioProxyContracts.API.V1.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        uniqueName: String,
        defaultTtl: Int64? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        geoMatchLevel: TwilioProxyContracts.API.V1.Services.Request.Create.GeoMatchLevel? = nil,
        numberSelectionBehavior: TwilioProxyContracts.API.V1.Services.Request.Create.NumberSelectionBehavior? = nil,
        interceptCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        outOfSessionCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        chatInstanceSid: String? = nil
    ) async throws(Twilio.Proxy.Failure) -> Twilio.Proxy.Service {
        try await self.contract.v1.services.create(
            TwilioProxyContracts.API.V1.Services.Request.Create(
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
}
