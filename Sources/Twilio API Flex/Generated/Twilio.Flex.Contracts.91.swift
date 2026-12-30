public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V2 {
    public struct WebChats: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V2 {
    public var webChats: Twilio.Flex.Path.V2.WebChats { .init(contract: contract) }
}

extension Twilio.Flex.Path.V2.WebChats {
    public func create(
        addressSid: String,
        chatFriendlyName: String? = nil,
        customerFriendlyName: String? = nil,
        preEngagementData: String? = nil,
        identity: String? = nil,
        uiVersion: String? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V2WebChannel {
        try await self.contract.v2.webChats.create(
            TwilioFlexContracts.API.V2.WebChats.Request.CreateHeaders(uiVersion: uiVersion),
            TwilioFlexContracts.API.V2.WebChats.Request.Create(
                addressSid: addressSid,
                chatFriendlyName: chatFriendlyName,
                customerFriendlyName: customerFriendlyName,
                preEngagementData: preEngagementData,
                identity: identity
            )
        )
    }
}
