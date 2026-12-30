public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.SMS {
    public struct ShortCode: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.SMS {
    public func shortCode(_ sid: String) -> Twilio.Path.Account.SMS.ShortCode { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.SMS.ShortCode {
    public func get() async throws(Twilio.Failure) -> Twilio.ShortCode { try await self.contract.accounts.sms.shortCodes.get(accountSid: self.accountSid, sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        apiVersion: String? = nil,
        smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsMethod: TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.SmsMethod? = nil,
        smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsFallbackMethod: TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.SmsFallbackMethod? = nil
    ) async throws(Twilio.Failure) -> Twilio.ShortCode {
        try await self.contract.accounts.sms.shortCodes.update(
            accountSid: self.accountSid,
            sid: self.sid,
            TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update(
                friendlyName: friendlyName,
                apiVersion: apiVersion,
                smsUrl: smsUrl,
                smsMethod: smsMethod,
                smsFallbackUrl: smsFallbackUrl,
                smsFallbackMethod: smsFallbackMethod
            )
        )
    }
}
