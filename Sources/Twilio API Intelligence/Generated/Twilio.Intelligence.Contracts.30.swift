public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2 {
    public struct Transcripts: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V2 {
    public var transcripts: Twilio.Intelligence.Path.V2.Transcripts { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V2.Transcripts {
    public func list(
        serviceSid: String? = nil,
        beforeStartTime: String? = nil,
        afterStartTime: String? = nil,
        beforeDateCreated: String? = nil,
        afterDateCreated: String? = nil,
        status: String? = nil,
        languageCode: String? = nil,
        sourceSid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V2.Transcripts.Reply.List {
        try await self.contract.v2.transcripts.list(
            TwilioIntelligenceContracts.API.V2.Transcripts.Request.ListQuery(
                serviceSid: serviceSid,
                beforeStartTime: beforeStartTime,
                afterStartTime: afterStartTime,
                beforeDateCreated: beforeDateCreated,
                afterDateCreated: afterDateCreated,
                status: status,
                languageCode: languageCode,
                sourceSid: sourceSid,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        ).body
    }

    public func create(
        serviceSid: String,
        channel: [String: String],
        customerKey: String? = nil,
        mediaStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.Transcript {
        try await self.contract.v2.transcripts.create(
            TwilioIntelligenceContracts.API.V2.Transcripts.Request.Create(serviceSid: serviceSid, channel: channel, customerKey: customerKey, mediaStartTime: mediaStartTime)
        ).body
    }

    public func listReply(
        serviceSid: String? = nil,
        beforeStartTime: String? = nil,
        afterStartTime: String? = nil,
        beforeDateCreated: String? = nil,
        afterDateCreated: String? = nil,
        status: String? = nil,
        languageCode: String? = nil,
        sourceSid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Transcripts.Reply.List> {
        try await self.contract.v2.transcripts.list(
            TwilioIntelligenceContracts.API.V2.Transcripts.Request.ListQuery(
                serviceSid: serviceSid,
                beforeStartTime: beforeStartTime,
                afterStartTime: afterStartTime,
                beforeDateCreated: beforeDateCreated,
                afterDateCreated: afterDateCreated,
                status: status,
                languageCode: languageCode,
                sourceSid: sourceSid,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func createReply(
        serviceSid: String,
        channel: [String: String],
        customerKey: String? = nil,
        mediaStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Transcripts.Reply.CreateHeaders, Twilio.Intelligence.Transcript> {
        try await self.contract.v2.transcripts.create(
            TwilioIntelligenceContracts.API.V2.Transcripts.Request.Create(serviceSid: serviceSid, channel: channel, customerKey: customerKey, mediaStartTime: mediaStartTime)
        )
    }
}
