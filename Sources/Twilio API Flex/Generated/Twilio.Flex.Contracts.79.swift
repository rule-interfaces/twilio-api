public import Coder
public import IETF_RFC_3986
public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct FlexFlow: Sendable {
        package let contract: TwilioFlexContracts.API
        package let sid: String
    }
}

extension Twilio.Flex.Path.V1 {
    public func flexFlow(_ sid: String) -> Twilio.Flex.Path.V1.FlexFlow { .init(contract: contract, sid: sid) }
}

extension Twilio.Flex.Path.V1.FlexFlow {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1FlexFlow { try await self.contract.v1.flexFlows.get(sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        chatServiceSid: String? = nil,
        channelType: TwilioFlexContracts.API.V1.FlexFlows.Request.Update.ChannelType? = nil,
        contactIdentity: String? = nil,
        enabled: Bool? = nil,
        integrationType: TwilioFlexContracts.API.V1.FlexFlows.Request.Update.IntegrationType? = nil,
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
        try await self.contract.v1.flexFlows.update(
            sid: self.sid,
            TwilioFlexContracts.API.V1.FlexFlows.Request.Update(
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

    public func delete() async throws(Twilio.Flex.Failure) { try await self.contract.v1.flexFlows.delete(sid: self.sid) }
}
