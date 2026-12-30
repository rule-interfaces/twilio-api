public import Coder
public import IETF_RFC_3986
public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct FlexFlows: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1 {
    public var flexFlows: Twilio.Flex.Path.V1.FlexFlows { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.FlexFlows {
    public func list(
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.FlexFlows.Reply.List {
        try await self.contract.v1.flexFlows.list(TwilioFlexContracts.API.V1.FlexFlows.Request.ListQuery(friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String,
        chatServiceSid: String,
        channelType: TwilioFlexContracts.API.V1.FlexFlows.Request.Create.ChannelType,
        contactIdentity: String? = nil,
        enabled: Bool? = nil,
        integrationType: TwilioFlexContracts.API.V1.FlexFlows.Request.Create.IntegrationType? = nil,
        integrationFlowSid: String? = nil,
        integrationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        integrationWorkspaceSid: String? = nil,
        integrationWorkflowSid: String? = nil,
        integrationChannel: String? = nil,
        integrationTimeout: Int64? = nil,
        integrationPriority: Int64? = nil,
        integrationCreationOnMessage: Bool? = nil,
        longLived: Bool? = nil,
        janitorEnabled: Bool? = nil,
        integrationRetryCount: Int64? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1FlexFlow {
        try await self.contract.v1.flexFlows.create(
            TwilioFlexContracts.API.V1.FlexFlows.Request.Create(
                friendlyName: friendlyName,
                chatServiceSid: chatServiceSid,
                channelType: channelType,
                contactIdentity: contactIdentity,
                enabled: enabled,
                integrationType: integrationType,
                integrationFlowSid: integrationFlowSid,
                integrationUrl: integrationUrl,
                integrationWorkspaceSid: integrationWorkspaceSid,
                integrationWorkflowSid: integrationWorkflowSid,
                integrationChannel: integrationChannel,
                integrationTimeout: integrationTimeout,
                integrationPriority: integrationPriority,
                integrationCreationOnMessage: integrationCreationOnMessage,
                longLived: longLived,
                janitorEnabled: janitorEnabled,
                integrationRetryCount: integrationRetryCount
            )
        )
    }
}
