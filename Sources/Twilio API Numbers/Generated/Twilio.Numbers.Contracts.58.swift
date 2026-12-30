public import JSON
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.SigningRequest {
    public struct Configuration: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.SigningRequest {
    public var configuration: Twilio.Numbers.Path.V1.SigningRequest.Configuration { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.SigningRequest.Configuration {
    public func list(
        country: String? = nil,
        product: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Reply.List {
        try await self.contract.v1.signingRequest.configuration.list(
            TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Request.ListQuery(country: country, product: product, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1SigningRequestConfiguration {
        try await self.contract.v1.signingRequest.configuration.create(request)
    }
}
