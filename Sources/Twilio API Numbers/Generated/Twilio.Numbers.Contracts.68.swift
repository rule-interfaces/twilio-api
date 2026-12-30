public import Coder
public import IETF_RFC_3986
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.HostedNumber {
    public struct Orders: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.HostedNumber {
    public var orders: Twilio.Numbers.Path.V2.HostedNumber.Orders { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.HostedNumber.Orders {
    public func list(
        status: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.ListQuery.Status? = nil,
        smsCapability: Bool? = nil,
        phoneNumber: String? = nil,
        incomingPhoneNumberSid: String? = nil,
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.HostedNumber.Orders.Reply.List {
        try await self.contract.v2.hostedNumber.orders.list(
            TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.ListQuery(
                status: status,
                smsCapability: smsCapability,
                phoneNumber: phoneNumber,
                incomingPhoneNumberSid: incomingPhoneNumberSid,
                friendlyName: friendlyName,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        phoneNumber: String,
        contactPhoneNumber: String,
        addressSid: String,
        email: String,
        accountSid: String? = nil,
        friendlyName: String? = nil,
        ccEmails: [String]? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.SmsMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsCapability: Bool? = nil,
        smsFallbackMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.SmsFallbackMethod? = nil,
        statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.StatusCallbackMethod? = nil,
        smsApplicationSid: String? = nil,
        contactTitle: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2HostedNumberOrder {
        try await self.contract.v2.hostedNumber.orders.create(
            TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create(
                phoneNumber: phoneNumber,
                contactPhoneNumber: contactPhoneNumber,
                addressSid: addressSid,
                email: email,
                accountSid: accountSid,
                friendlyName: friendlyName,
                ccEmails: ccEmails,
                smsUrl: smsUrl,
                smsMethod: smsMethod,
                smsFallbackUrl: smsFallbackUrl,
                smsCapability: smsCapability,
                smsFallbackMethod: smsFallbackMethod,
                statusCallbackUrl: statusCallbackUrl,
                statusCallbackMethod: statusCallbackMethod,
                smsApplicationSid: smsApplicationSid,
                contactTitle: contactTitle
            )
        )
    }
}
