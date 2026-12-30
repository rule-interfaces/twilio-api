public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public struct ChannelEndpointAssignments: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerProfileSid: String
    }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public var channelEndpointAssignments: Twilio.Trusthub.Path.V1.CustomerProfile.ChannelEndpointAssignments { .init(contract: contract, customerProfileSid: customerProfileSid) }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile.ChannelEndpointAssignments {
    public func list(
        channelEndpointSid: String? = nil,
        channelEndpointSids: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Reply.List {
        try await self.contract.v1.customerProfiles.channelEndpointAssignments.list(
            customerProfileSid: self.customerProfileSid,
            TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Request.ListQuery(
                channelEndpointSid: channelEndpointSid,
                channelEndpointSids: channelEndpointSids,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(channelEndpointType: String, channelEndpointSid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileChannelEndpointAssignment {
        try await self.contract.v1.customerProfiles.channelEndpointAssignments.create(
            customerProfileSid: self.customerProfileSid,
            TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Request.Create(channelEndpointType: channelEndpointType, channelEndpointSid: channelEndpointSid)
        )
    }
}
