public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.A2p {
    public struct BrandRegistrations: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1.A2p {
    public var brandRegistrations: Twilio.Messaging.Path.V1.A2p.BrandRegistrations { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V1.A2p.BrandRegistrations {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Reply.List {
        try await self.contract.v1.a2p.brandRegistrations.list(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        customerProfileBundleSid: String,
        a2PProfileBundleSid: String,
        brandType: String? = nil,
        mock: Bool? = nil,
        skipAutomaticSecVet: Bool? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrations {
        try await self.contract.v1.a2p.brandRegistrations.create(
            TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Request.Create(
                customerProfileBundleSid: customerProfileBundleSid,
                a2PProfileBundleSid: a2PProfileBundleSid,
                brandType: brandType,
                mock: mock,
                skipAutomaticSecVet: skipAutomaticSecVet
            )
        )
    }
}
