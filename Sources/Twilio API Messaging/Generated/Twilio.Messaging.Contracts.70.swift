public import Coder
public import IETF_RFC_3986
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1 {
    public struct Service: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1 {
    public func service(_ serviceSid: String) -> Twilio.Messaging.Path.V1.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Messaging.Path.V1.Service {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Service { try await self.contract.v1.services.get(serviceSid: self.serviceSid) }

    public func update(
        friendlyName: String? = nil,
        inboundRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        inboundMethod: TwilioMessagingContracts.API.V1.Services.Request.Update.InboundMethod? = nil,
        fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        fallbackMethod: TwilioMessagingContracts.API.V1.Services.Request.Update.FallbackMethod? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        stickySender: Bool? = nil,
        mmsConverter: Bool? = nil,
        smartEncoding: Bool? = nil,
        scanMessageContent: TwilioMessagingContracts.API.V1.Services.Request.Update.ScanMessageContent? = nil,
        fallbackToLongCode: Bool? = nil,
        areaCodeGeomatch: Bool? = nil,
        validityPeriod: Int64? = nil,
        synchronousValidation: Bool? = nil,
        usecase: String? = nil,
        useInboundWebhookOnNumber: Bool? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Service {
        try await self.contract.v1.services.update(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.Request.Update(
                friendlyName: friendlyName,
                inboundRequestUrl: inboundRequestUrl,
                inboundMethod: inboundMethod,
                fallbackUrl: fallbackUrl,
                fallbackMethod: fallbackMethod,
                statusCallback: statusCallback,
                stickySender: stickySender,
                mmsConverter: mmsConverter,
                smartEncoding: smartEncoding,
                scanMessageContent: scanMessageContent,
                fallbackToLongCode: fallbackToLongCode,
                areaCodeGeomatch: areaCodeGeomatch,
                validityPeriod: validityPeriod,
                synchronousValidation: synchronousValidation,
                usecase: usecase,
                useInboundWebhookOnNumber: useInboundWebhookOnNumber
            )
        )
    }

    public func delete() async throws(Twilio.Messaging.Failure) { try await self.contract.v1.services.delete(serviceSid: self.serviceSid) }
}
