public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct Verifications: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public var verifications: Twilio.Verify.Path.V2.Service.Verifications { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.Verifications {
    public func create(
        to: String,
        channel: String,
        customFriendlyName: String? = nil,
        customMessage: String? = nil,
        sendDigits: String? = nil,
        locale: String? = nil,
        customCode: String? = nil,
        amount: String? = nil,
        payee: String? = nil,
        rateLimits: [String: String]? = nil,
        channelConfiguration: [String: String]? = nil,
        appHash: String? = nil,
        templateSid: String? = nil,
        templateCustomSubstitutions: String? = nil,
        templates: String? = nil,
        deviceIp: String? = nil,
        enableSnaClientToken: Bool? = nil,
        riskCheck: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create.RiskCheck? = nil,
        tags: String? = nil,
        riskTelemetryId: String? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceVerification {
        try await self.contract.v2.services.verifications.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create(
                to: to,
                channel: channel,
                customFriendlyName: customFriendlyName,
                customMessage: customMessage,
                sendDigits: sendDigits,
                locale: locale,
                customCode: customCode,
                amount: amount,
                payee: payee,
                rateLimits: rateLimits,
                channelConfiguration: channelConfiguration,
                appHash: appHash,
                templateSid: templateSid,
                templateCustomSubstitutions: templateCustomSubstitutions,
                templates: templates,
                deviceIp: deviceIp,
                enableSnaClientToken: enableSnaClientToken,
                riskCheck: riskCheck,
                tags: tags,
                riskTelemetryId: riskTelemetryId
            )
        ).body
    }

    public func createReply(
        to: String,
        channel: String,
        customFriendlyName: String? = nil,
        customMessage: String? = nil,
        sendDigits: String? = nil,
        locale: String? = nil,
        customCode: String? = nil,
        amount: String? = nil,
        payee: String? = nil,
        rateLimits: [String: String]? = nil,
        channelConfiguration: [String: String]? = nil,
        appHash: String? = nil,
        templateSid: String? = nil,
        templateCustomSubstitutions: String? = nil,
        templates: String? = nil,
        deviceIp: String? = nil,
        enableSnaClientToken: Bool? = nil,
        riskCheck: TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create.RiskCheck? = nil,
        tags: String? = nil,
        riskTelemetryId: String? = nil
    ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<TwilioVerifyContracts.API.V2.Services.Verifications.Reply.CreateHeaders, Twilio.Verify.ServiceVerification> {
        try await self.contract.v2.services.verifications.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.Verifications.Request.Create(
                to: to,
                channel: channel,
                customFriendlyName: customFriendlyName,
                customMessage: customMessage,
                sendDigits: sendDigits,
                locale: locale,
                customCode: customCode,
                amount: amount,
                payee: payee,
                rateLimits: rateLimits,
                channelConfiguration: channelConfiguration,
                appHash: appHash,
                templateSid: templateSid,
                templateCustomSubstitutions: templateCustomSubstitutions,
                templates: templates,
                deviceIp: deviceIp,
                enableSnaClientToken: enableSnaClientToken,
                riskCheck: riskCheck,
                tags: tags,
                riskTelemetryId: riskTelemetryId
            )
        )
    }
}
