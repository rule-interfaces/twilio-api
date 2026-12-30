public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct ShortCodes: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public var shortCodes: Twilio.Messaging.Path.V1.Service.ShortCodes { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Messaging.Path.V1.Service.ShortCodes {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.ShortCodes.Reply.List {
        try await self.contract.v1.services.shortCodes.list(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.ShortCodes.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(shortCodeSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceShortCode {
        try await self.contract.v1.services.shortCodes.create(serviceSid: self.serviceSid, TwilioMessagingContracts.API.V1.Services.ShortCodes.Request.Create(shortCodeSid: shortCodeSid)).body
    }

    public func createReply(shortCodeSid: String) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1ServiceShortCode> {
        try await self.contract.v1.services.shortCodes.create(serviceSid: self.serviceSid, TwilioMessagingContracts.API.V1.Services.ShortCodes.Request.Create(shortCodeSid: shortCodeSid))
    }
}
