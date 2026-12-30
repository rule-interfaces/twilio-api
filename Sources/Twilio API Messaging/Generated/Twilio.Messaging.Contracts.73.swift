public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct PhoneNumbers: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public var phoneNumbers: Twilio.Messaging.Path.V1.Service.PhoneNumbers { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Messaging.Path.V1.Service.PhoneNumbers {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Reply.List {
        try await self.contract.v1.services.phoneNumbers.list(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(phoneNumberSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServicePhoneNumber {
        try await self.contract.v1.services.phoneNumbers.create(serviceSid: self.serviceSid, TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Request.Create(phoneNumberSid: phoneNumberSid)).body
    }

    public func createReply(phoneNumberSid: String) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1ServicePhoneNumber> {
        try await self.contract.v1.services.phoneNumbers.create(serviceSid: self.serviceSid, TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Request.Create(phoneNumberSid: phoneNumberSid))
    }
}
