public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct ConnectApp: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account {
    public func connectApp(_ sid: String) -> Twilio.Path.Account.ConnectApp { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.ConnectApp {
    public func get() async throws(Twilio.Failure) -> Twilio.ConnectApp { try await self.contract.accounts.connectApps.get(accountSid: self.accountSid, sid: self.sid) }

    public func update(
        authorizeRedirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        companyName: String? = nil,
        deauthorizeCallbackMethod: TwilioContracts1.Accounts.ConnectApps.Request.Update.DeauthorizeCallbackMethod? = nil,
        deauthorizeCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        description: String? = nil,
        friendlyName: String? = nil,
        homepageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        permissions: [TwilioContracts1.Accounts.ConnectApps.Request.Update.Permissions]? = nil
    ) async throws(Twilio.Failure) -> Twilio.ConnectApp {
        try await self.contract.accounts.connectApps.update(
            accountSid: self.accountSid,
            sid: self.sid,
            TwilioContracts1.Accounts.ConnectApps.Request.Update(
                authorizeRedirectUrl: authorizeRedirectUrl,
                companyName: companyName,
                deauthorizeCallbackMethod: deauthorizeCallbackMethod,
                deauthorizeCallbackUrl: deauthorizeCallbackUrl,
                description: description,
                friendlyName: friendlyName,
                homepageUrl: homepageUrl,
                permissions: permissions
            )
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.connectApps.delete(accountSid: self.accountSid, sid: self.sid) }
}
