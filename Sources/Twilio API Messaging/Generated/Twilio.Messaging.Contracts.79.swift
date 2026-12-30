public import Coder
public import IETF_RFC_3986
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service.Compliance {
    public struct Usa2pStep: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Messaging.Path.V1.Service.Compliance {
    public func usa2p(_ sid: String) -> Twilio.Messaging.Path.V1.Service.Compliance.Usa2pStep { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Messaging.Path.V1.Service.Compliance.Usa2pStep {
    public func get(xTwilioApiVersion: String? = nil) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceUsAppToPersonResponse {
        try await self.contract.v1.services.compliance.usa2p.get(
            serviceSid: self.serviceSid,
            sid: self.sid,
            TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.GetHeaders(xTwilioApiVersion: xTwilioApiVersion)
        )
    }

    public func update(
        hasEmbeddedLinks: Bool,
        hasEmbeddedPhone: Bool,
        messageSamples: [String],
        messageFlow: String,
        description: String,
        ageGated: Bool,
        directLending: Bool,
        privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        xTwilioApiVersion: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceUsAppToPersonResponse {
        try await self.contract.v1.services.compliance.usa2p.update(
            serviceSid: self.serviceSid,
            sid: self.sid,
            TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.UpdateHeaders(xTwilioApiVersion: xTwilioApiVersion),
            TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.Update(
                hasEmbeddedLinks: hasEmbeddedLinks,
                hasEmbeddedPhone: hasEmbeddedPhone,
                messageSamples: messageSamples,
                messageFlow: messageFlow,
                description: description,
                ageGated: ageGated,
                directLending: directLending,
                privacyPolicyUrl: privacyPolicyUrl,
                termsAndConditionsUrl: termsAndConditionsUrl
            )
        )
    }

    public func delete() async throws(Twilio.Messaging.Failure) { try await self.contract.v1.services.compliance.usa2p.delete(serviceSid: self.serviceSid, sid: self.sid) }
}
