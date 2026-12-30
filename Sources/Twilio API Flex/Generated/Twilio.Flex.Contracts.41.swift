public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct Channels: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1 {
    public var channels: Twilio.Flex.Path.V1.Channels { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Channels {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Channels.Reply.List {
        try await self.contract.v1.channels.list(TwilioFlexContracts.API.V1.Channels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        flexFlowSid: String,
        identity: String,
        chatUserFriendlyName: String,
        chatFriendlyName: String,
        target: String? = nil,
        chatUniqueName: String? = nil,
        preEngagementData: String? = nil,
        taskSid: String? = nil,
        taskAttributes: String? = nil,
        longLived: Bool? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Channel {
        try await self.contract.v1.channels.create(
            TwilioFlexContracts.API.V1.Channels.Request.Create(
                flexFlowSid: flexFlowSid,
                identity: identity,
                chatUserFriendlyName: chatUserFriendlyName,
                chatFriendlyName: chatFriendlyName,
                target: target,
                chatUniqueName: chatUniqueName,
                preEngagementData: preEngagementData,
                taskSid: taskSid,
                taskAttributes: taskAttributes,
                longLived: longLived
            )
        )
    }
}
