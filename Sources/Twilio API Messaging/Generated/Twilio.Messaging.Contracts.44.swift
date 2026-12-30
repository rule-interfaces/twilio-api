public import Coder
public import IETF_RFC_3986
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1 {
    public struct Services: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1 {
    public var services: Twilio.Messaging.Path.V1.Services { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V1.Services {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        friendlyNameQuery: String? = nil,
        senderSidQuery: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.Reply.List {
        try await self.contract.v1.services.list(
            TwilioMessagingContracts.API.V1.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken, friendlyNameQuery: friendlyNameQuery, senderSidQuery: senderSidQuery)
        )
    }

    public func create(
        friendlyName: String,
        inboundRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        inboundMethod: TwilioMessagingContracts.API.V1.Services.Request.Create.InboundMethod? = nil,
        fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        fallbackMethod: TwilioMessagingContracts.API.V1.Services.Request.Create.FallbackMethod? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        stickySender: Bool? = nil,
        mmsConverter: Bool? = nil,
        smartEncoding: Bool? = nil,
        scanMessageContent: TwilioMessagingContracts.API.V1.Services.Request.Create.ScanMessageContent? = nil,
        fallbackToLongCode: Bool? = nil,
        areaCodeGeomatch: Bool? = nil,
        validityPeriod: Int64? = nil,
        synchronousValidation: Bool? = nil,
        usecase: String? = nil,
        useInboundWebhookOnNumber: Bool? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Service {
        try await self.contract.v1.services.create(
            TwilioMessagingContracts.API.V1.Services.Request.Create(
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
}
