public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.Entity {
    public struct Factors: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let identity: String
    }
}

extension Twilio.Verify.Path.V2.Service.Entity {
    public var factors: Twilio.Verify.Path.V2.Service.Entity.Factors { .init(contract: contract, serviceSid: serviceSid, identity: identity) }
}

extension Twilio.Verify.Path.V2.Service.Entity.Factors {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Entities.Factors.Reply.List {
        try await self.contract.v2.services.entities.factors.list(
            serviceSid: self.serviceSid,
            identity: self.identity,
            TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String,
        factorType: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.FactorType,
        bindingAlg: String? = nil,
        bindingPublicKey: String? = nil,
        configAppId: String? = nil,
        configNotificationPlatform: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.ConfigNotificationPlatform? = nil,
        configNotificationToken: String? = nil,
        configSdkVersion: String? = nil,
        bindingSecret: String? = nil,
        configTimeStep: Int64? = nil,
        configSkew: Int64? = nil,
        configCodeLength: Int64? = nil,
        configAlg: TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create.ConfigAlg? = nil,
        metadata: [String: String]? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceEntityNewFactor {
        try await self.contract.v2.services.entities.factors.create(
            serviceSid: self.serviceSid,
            identity: self.identity,
            TwilioVerifyContracts.API.V2.Services.Entities.Factors.Request.Create(
                friendlyName: friendlyName,
                factorType: factorType,
                bindingAlg: bindingAlg,
                bindingPublicKey: bindingPublicKey,
                configAppId: configAppId,
                configNotificationPlatform: configNotificationPlatform,
                configNotificationToken: configNotificationToken,
                configSdkVersion: configSdkVersion,
                bindingSecret: bindingSecret,
                configTimeStep: configTimeStep,
                configSkew: configSkew,
                configCodeLength: configCodeLength,
                configAlg: configAlg,
                metadata: metadata
            )
        )
    }
}
