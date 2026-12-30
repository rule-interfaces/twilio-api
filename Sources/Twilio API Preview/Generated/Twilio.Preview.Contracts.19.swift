public import Coder
public import IETF_RFC_3986
public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.HostedNumbers {
    public struct HostedNumberOrders: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path.HostedNumbers {
    public var hostedNumberOrders: Twilio.Preview.Path.HostedNumbers.HostedNumberOrders { .init(contract: contract) }
}

extension Twilio.Preview.Path.HostedNumbers.HostedNumberOrders {
    public func list(
        status: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.ListQuery.Status? = nil,
        phoneNumber: String? = nil,
        incomingPhoneNumberSid: String? = nil,
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Reply.List {
        try await self.contract.hostedNumbers.hostedNumberOrders.list(
            TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.ListQuery(
                status: status,
                phoneNumber: phoneNumber,
                incomingPhoneNumberSid: incomingPhoneNumberSid,
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        phoneNumber: String,
        smsCapability: Bool,
        accountSid: String? = nil,
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        ccEmails: [String]? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.SmsMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsFallbackMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.SmsFallbackMethod? = nil,
        statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.StatusCallbackMethod? = nil,
        smsApplicationSid: String? = nil,
        addressSid: String? = nil,
        email: String? = nil,
        verificationType: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.VerificationType? = nil,
        verificationDocumentSid: String? = nil
    ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersHostedNumberOrder {
        try await self.contract.hostedNumbers.hostedNumberOrders.create(
            TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create(
                phoneNumber: phoneNumber,
                smsCapability: smsCapability,
                accountSid: accountSid,
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                ccEmails: ccEmails,
                smsUrl: smsUrl,
                smsMethod: smsMethod,
                smsFallbackUrl: smsFallbackUrl,
                smsFallbackMethod: smsFallbackMethod,
                statusCallbackUrl: statusCallbackUrl,
                statusCallbackMethod: statusCallbackMethod,
                smsApplicationSid: smsApplicationSid,
                addressSid: addressSid,
                email: email,
                verificationType: verificationType,
                verificationDocumentSid: verificationDocumentSid
            )
        )
    }
}
