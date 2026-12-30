public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct TrustProducts: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var trustProducts: Twilio.Trusthub.Path.V1.TrustProducts { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.TrustProducts {
    public func list(
        status: TwilioTrusthubContracts.API.V1.TrustProducts.Request.ListQuery.Status? = nil,
        friendlyName: String? = nil,
        policySid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.TrustProducts.Reply.List {
        try await self.contract.v1.trustProducts.list(
            TwilioTrusthubContracts.API.V1.TrustProducts.Request.ListQuery(status: status, friendlyName: friendlyName, policySid: policySid, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String,
        email: String,
        policySid: String,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProduct {
        try await self.contract.v1.trustProducts.create(
            TwilioTrusthubContracts.API.V1.TrustProducts.Request.Create(friendlyName: friendlyName, email: email, policySid: policySid, statusCallback: statusCallback)
        )
    }
}
