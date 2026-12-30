public import Coder
public import IETF_RFC_3986
public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct Tests: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public var tests: Twilio.Webhooks.Path.V1.Webhooks.Tests { .init(contract: contract) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.Tests {
    public func create(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        settingId: String,
        method: TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request.Create.Method? = nil
    ) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.TestResult {
        try await self.contract.v1.webhooks.tests.create(TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request.Create(url: url, settingId: settingId, method: method))
    }
}
