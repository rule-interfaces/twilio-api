public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Applications: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var applications: Twilio.Path.Account.Applications { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Applications {
    public func list(
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Applications.Reply.List {
        try await self.contract.accounts.applications.list(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.Applications.Request.ListQuery(friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        apiVersion: String? = nil,
        voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceMethod: TwilioContracts1.Accounts.Applications.Request.Create.VoiceMethod? = nil,
        voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        voiceFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.VoiceFallbackMethod? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.StatusCallbackMethod? = nil,
        voiceCallerIdLookup: Bool? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioContracts1.Accounts.Applications.Request.Create.SmsMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.SmsFallbackMethod? = nil,
        smsStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        messageStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        friendlyName: String? = nil,
        publicApplicationConnectEnabled: Bool? = nil
    ) async throws(Twilio.Failure) -> Twilio.Application {
        try await self.contract.accounts.applications.create(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.Applications.Request.Create(
                apiVersion: apiVersion,
                voiceUrl: voiceUrl,
                voiceMethod: voiceMethod,
                voiceFallbackUrl: voiceFallbackUrl,
                voiceFallbackMethod: voiceFallbackMethod,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod,
                voiceCallerIdLookup: voiceCallerIdLookup,
                smsUrl: smsUrl,
                smsMethod: smsMethod,
                smsFallbackUrl: smsFallbackUrl,
                smsFallbackMethod: smsFallbackMethod,
                smsStatusCallback: smsStatusCallback,
                messageStatusCallback: messageStatusCallback,
                friendlyName: friendlyName,
                publicApplicationConnectEnabled: publicApplicationConnectEnabled
            )
        )
    }
}
