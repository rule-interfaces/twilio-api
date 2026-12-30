public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct IpRecords: Sendable {
        package let contract: TwilioVoiceContracts.API
    }
}

extension Twilio.Voice.Path.V1 {
    public var ipRecords: Twilio.Voice.Path.V1.IpRecords { .init(contract: contract) }
}

extension Twilio.Voice.Path.V1.IpRecords {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.IpRecords.Reply.List {
        try await self.contract.v1.ipRecords.list(TwilioVoiceContracts.API.V1.IpRecords.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(ipAddress: String, friendlyName: String? = nil, cidrPrefixLength: Int64? = nil) async throws(Twilio.Voice.Failure) -> Twilio.Voice.IpRecord {
        try await self.contract.v1.ipRecords.create(TwilioVoiceContracts.API.V1.IpRecords.Request.Create(ipAddress: ipAddress, friendlyName: friendlyName, cidrPrefixLength: cidrPrefixLength))
    }
}
