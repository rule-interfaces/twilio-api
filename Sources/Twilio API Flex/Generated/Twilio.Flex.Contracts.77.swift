public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct WebChannels: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1 {
    public var webChannels: Twilio.Flex.Path.V1.WebChannels { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.WebChannels {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.WebChannels.Reply.List {
        try await self.contract.v1.webChannels.list(TwilioFlexContracts.API.V1.WebChannels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        flexFlowSid: String,
        identity: String,
        customerFriendlyName: String,
        chatFriendlyName: String,
        chatUniqueName: String? = nil,
        preEngagementData: String? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1WebChannel {
        try await self.contract.v1.webChannels.create(
            TwilioFlexContracts.API.V1.WebChannels.Request.Create(
                flexFlowSid: flexFlowSid,
                identity: identity,
                customerFriendlyName: customerFriendlyName,
                chatFriendlyName: chatFriendlyName,
                chatUniqueName: chatUniqueName,
                preEngagementData: preEngagementData
            )
        )
    }
}
