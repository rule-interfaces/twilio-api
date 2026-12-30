public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.Entity {
    public struct Factor: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let identity: String
        package let sid: String
    }
}

extension Twilio.Verify.Path.V2.Service.Entity {
    public func factor(_ sid: String) -> Twilio.Verify.Path.V2.Service.Entity.Factor { .init(contract: contract, serviceSid: serviceSid, identity: identity, sid: sid) }
}

extension Twilio.Verify.Path.V2.Service.Entity.Factor {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityFactor {
        try await self.contract.v2.services.entities.factors.get(serviceSid: self.serviceSid, identity: self.identity, sid: self.sid)
    }

    public func update(
        authPayload: String? = nil,
        friendlyName: String? = nil,
        configNotificationToken: String? = nil,
        configSdkVersion: String? = nil,
        configTimeStep: Int64? = nil,
        configSkew: Int64? = nil,
        configCodeLength: Int64? = nil,
        configAlg: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update.ConfigAlg? = nil,
        configNotificationPlatform: String? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityFactor {
        try await self.contract.v2.services.entities.factors.update(
            serviceSid: self.serviceSid,
            identity: self.identity,
            sid: self.sid,
            TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update(
                authPayload: authPayload,
                friendlyName: friendlyName,
                configNotificationToken: configNotificationToken,
                configSdkVersion: configSdkVersion,
                configTimeStep: configTimeStep,
                configSkew: configSkew,
                configCodeLength: configCodeLength,
                configAlg: configAlg,
                configNotificationPlatform: configNotificationPlatform
            )
        ).body
    }

    public func delete() async throws(Twilio.Verify.Failure) { try await self.contract.v2.services.entities.factors.delete(serviceSid: self.serviceSid, identity: self.identity, sid: self.sid) }

    public func updateReply(
        authPayload: String? = nil,
        friendlyName: String? = nil,
        configNotificationToken: String? = nil,
        configSdkVersion: String? = nil,
        configTimeStep: Int64? = nil,
        configSkew: Int64? = nil,
        configCodeLength: Int64? = nil,
        configAlg: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update.ConfigAlg? = nil,
        configNotificationPlatform: String? = nil
    ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.UpdateHeaders, Twilio.Verify.ServiceEntityFactor> {
        try await self.contract.v2.services.entities.factors.update(
            serviceSid: self.serviceSid,
            identity: self.identity,
            sid: self.sid,
            TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Update(
                authPayload: authPayload,
                friendlyName: friendlyName,
                configNotificationToken: configNotificationToken,
                configSdkVersion: configSdkVersion,
                configTimeStep: configTimeStep,
                configSkew: configSkew,
                configCodeLength: configCodeLength,
                configAlg: configAlg,
                configNotificationPlatform: configNotificationPlatform
            )
        )
    }
}
