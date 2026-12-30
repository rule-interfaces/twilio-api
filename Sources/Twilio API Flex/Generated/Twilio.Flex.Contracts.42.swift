public import JSON
public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct Configuration: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1 {
    public var configuration: Twilio.Flex.Path.V1.Configuration { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Configuration {
    public func get(uiVersion: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Configuration {
        try await self.contract.v1.configuration.get(TwilioFlexContracts.API.V1.Configuration.Request.GetQuery(uiVersion: uiVersion))
    }

    public func update(_ request: JSON) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Configuration { try await self.contract.v1.configuration.update(request) }
}
