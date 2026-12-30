public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public struct ChannelEndpointAssignments: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let trustProductSid: String
    }
}

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public var channelEndpointAssignments: Twilio.Trusthub.Path.V1.TrustProduct.ChannelEndpointAssignments { .init(contract: contract, trustProductSid: trustProductSid) }
}

extension Twilio.Trusthub.Path.V1.TrustProduct.ChannelEndpointAssignments {
    public func list(
        channelEndpointSid: String? = nil,
        channelEndpointSids: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Reply.List {
        try await self.contract.v1.trustProducts.channelEndpointAssignments.list(
            trustProductSid: self.trustProductSid,
            TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Request.ListQuery(
                channelEndpointSid: channelEndpointSid,
                channelEndpointSids: channelEndpointSids,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(channelEndpointType: String, channelEndpointSid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductChannelEndpointAssignment {
        try await self.contract.v1.trustProducts.channelEndpointAssignments.create(
            trustProductSid: self.trustProductSid,
            TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Request.Create(channelEndpointType: channelEndpointType, channelEndpointSid: channelEndpointSid)
        )
    }
}
