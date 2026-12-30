public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2 {
    public struct Services: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V2 {
    public var services: Twilio.Intelligence.Path.V2.Services { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V2.Services {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V2.Services.Reply.List {
        try await self.contract.v2.services.list(TwilioIntelligenceContracts.API.V2.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)).body
    }

    public func create(
        uniqueName: String,
        autoTranscribe: Bool? = nil,
        dataLogging: Bool? = nil,
        friendlyName: String? = nil,
        languageCode: String? = nil,
        autoRedaction: Bool? = nil,
        mediaRedaction: Bool? = nil,
        webhookUrl: String? = nil,
        webhookHttpMethod: TwilioIntelligenceContracts.API.V2.Services.Request.Create.WebhookHttpMethod? = nil,
        encryptionCredentialSid: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.Service {
        try await self.contract.v2.services.create(
            TwilioIntelligenceContracts.API.V2.Services.Request.Create(
                uniqueName: uniqueName,
                autoTranscribe: autoTranscribe,
                dataLogging: dataLogging,
                friendlyName: friendlyName,
                languageCode: languageCode,
                autoRedaction: autoRedaction,
                mediaRedaction: mediaRedaction,
                webhookUrl: webhookUrl,
                webhookHttpMethod: webhookHttpMethod,
                encryptionCredentialSid: encryptionCredentialSid
            )
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Services.Reply.List> {
        try await self.contract.v2.services.list(TwilioIntelligenceContracts.API.V2.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func createReply(
        uniqueName: String,
        autoTranscribe: Bool? = nil,
        dataLogging: Bool? = nil,
        friendlyName: String? = nil,
        languageCode: String? = nil,
        autoRedaction: Bool? = nil,
        mediaRedaction: Bool? = nil,
        webhookUrl: String? = nil,
        webhookHttpMethod: TwilioIntelligenceContracts.API.V2.Services.Request.Create.WebhookHttpMethod? = nil,
        encryptionCredentialSid: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.CreateHeaders, Twilio.Intelligence.Service> {
        try await self.contract.v2.services.create(
            TwilioIntelligenceContracts.API.V2.Services.Request.Create(
                uniqueName: uniqueName,
                autoTranscribe: autoTranscribe,
                dataLogging: dataLogging,
                friendlyName: friendlyName,
                languageCode: languageCode,
                autoRedaction: autoRedaction,
                mediaRedaction: mediaRedaction,
                webhookUrl: webhookUrl,
                webhookHttpMethod: webhookHttpMethod,
                encryptionCredentialSid: encryptionCredentialSid
            )
        )
    }
}
