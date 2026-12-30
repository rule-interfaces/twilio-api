public import Coder
public import IETF_RFC_3986
public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path.V1.Export {
    public struct Configuration: Sendable {
        package let contract: TwilioBulkexportsContracts.API
        package let resourceType: String
    }
}

extension Twilio.Bulkexports.Path.V1.Export {
    public var configuration: Twilio.Bulkexports.Path.V1.Export.Configuration { .init(contract: contract, resourceType: resourceType) }
}

extension Twilio.Bulkexports.Path.V1.Export.Configuration {
    public func get() async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportConfiguration { try await self.contract.v1.exports.configuration.get(resourceType: self.resourceType) }

    public func update(
        enabled: Bool? = nil,
        webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhookMethod: String? = nil
    ) async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportConfiguration {
        try await self.contract.v1.exports.configuration.update(
            resourceType: self.resourceType,
            TwilioBulkexportsContracts.API.V1.Exports.Configuration.Request.Update(enabled: enabled, webhookUrl: webhookUrl, webhookMethod: webhookMethod)
        )
    }
}
