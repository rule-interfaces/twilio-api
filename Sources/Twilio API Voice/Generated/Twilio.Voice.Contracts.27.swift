public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct SourceIpMappings: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1 {
    public var sourceIpMappings: Twilio.Voice.Path.V1.SourceIpMappings { .init(contract: contract) }
}

extension Twilio.Voice.Path.V1.SourceIpMappings {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.SourceIpMappings.Reply.List {
        try await self.contract.v1.sourceIpMappings.list(TwilioVoiceContracts.API.V1.SourceIpMappings.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(ipRecordSid: String, sipDomainSid: String) async throws(Twilio.Voice.Failure) -> Twilio.Voice.SourceIpMapping {
        try await self.contract.v1.sourceIpMappings.create(TwilioVoiceContracts.API.V1.SourceIpMappings.Request.Create(ipRecordSid: ipRecordSid, sipDomainSid: sipDomainSid))
    }
}
