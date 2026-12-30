public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct AitProtectionStep: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let channel: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public func aitProtection(_ channel: String) -> Twilio.Verify.Path.V2.Service.AitProtectionStep { .init(contract: contract, serviceSid: serviceSid, channel: channel) }
}

extension Twilio.Verify.Path.V2.Service.AitProtectionStep {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceAitProtection {
        try await self.contract.v2.services.aitProtection.get(serviceSid: self.serviceSid, channel: self.channel)
    }

    public func update(enabled: Bool, mode: TwilioVerifyContracts.API.V2.Services.AitProtection.Request.Update.Mode) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceAitProtection {
        try await self.contract.v2.services.aitProtection.update(
            serviceSid: self.serviceSid,
            channel: self.channel,
            TwilioVerifyContracts.API.V2.Services.AitProtection.Request.Update(enabled: enabled, mode: mode)
        )
    }
}
