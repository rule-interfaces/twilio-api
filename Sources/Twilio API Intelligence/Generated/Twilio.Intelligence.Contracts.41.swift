public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2 {
    public struct Service: Sendable {
        package let contract: TwilioIntelligenceContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Intelligence.Path.V2 {
    public func service(_ serviceSid: String) -> Twilio.Intelligence.Path.V2.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Intelligence.Path.V2.Service {
    public func get() async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.Service { try await self.contract.v2.services.get(serviceSid: self.serviceSid).body }

    public func update(
        autoTranscribe: Bool? = nil,
        dataLogging: Bool? = nil,
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        autoRedaction: Bool? = nil,
        mediaRedaction: Bool? = nil,
        webhookUrl: String? = nil,
        webhookHttpMethod: TwilioIntelligenceContracts.API.V2.Services.Request.Update.WebhookHttpMethod? = nil,
        encryptionCredentialSid: String? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.Service {
        try await self.contract.v2.services.update(
            serviceSid: self.serviceSid,
            TwilioIntelligenceContracts.API.V2.Services.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioIntelligenceContracts.API.V2.Services.Request.Update(
                autoTranscribe: autoTranscribe,
                dataLogging: dataLogging,
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                autoRedaction: autoRedaction,
                mediaRedaction: mediaRedaction,
                webhookUrl: webhookUrl,
                webhookHttpMethod: webhookHttpMethod,
                encryptionCredentialSid: encryptionCredentialSid
            )
        ).body
    }

    public func delete() async throws(Twilio.Intelligence.Failure) { _ = try await self.contract.v2.services.delete(serviceSid: self.serviceSid) }

    public func getReply() async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.GetHeaders, Twilio.Intelligence.Service> {
        try await self.contract.v2.services.get(serviceSid: self.serviceSid)
    }

    public func updateReply(
        autoTranscribe: Bool? = nil,
        dataLogging: Bool? = nil,
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        autoRedaction: Bool? = nil,
        mediaRedaction: Bool? = nil,
        webhookUrl: String? = nil,
        webhookHttpMethod: TwilioIntelligenceContracts.API.V2.Services.Request.Update.WebhookHttpMethod? = nil,
        encryptionCredentialSid: String? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.UpdateHeaders, Twilio.Intelligence.Service> {
        try await self.contract.v2.services.update(
            serviceSid: self.serviceSid,
            TwilioIntelligenceContracts.API.V2.Services.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioIntelligenceContracts.API.V2.Services.Request.Update(
                autoTranscribe: autoTranscribe,
                dataLogging: dataLogging,
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                autoRedaction: autoRedaction,
                mediaRedaction: mediaRedaction,
                webhookUrl: webhookUrl,
                webhookHttpMethod: webhookHttpMethod,
                encryptionCredentialSid: encryptionCredentialSid
            )
        )
    }

    public func deleteReply() async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v2.services.delete(serviceSid: self.serviceSid)
    }
}
