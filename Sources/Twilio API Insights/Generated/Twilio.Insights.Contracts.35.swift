public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.Voice {
    public struct Settings: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V1.Voice {
    public var settings: Twilio.Insights.Path.V1.Voice.Settings { .init(contract: contract) }
}

extension Twilio.Insights.Path.V1.Voice.Settings {
    public func get(subaccountSid: String? = nil) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1AccountSettings {
        try await self.contract.v1.voice.settings.get(TwilioInsightsContracts.API.V1.Voice.Settings.Request.GetQuery(subaccountSid: subaccountSid))
    }

    public func update(advancedFeatures: Bool? = nil, voiceTrace: Bool? = nil, subaccountSid: String? = nil) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1AccountSettings {
        try await self.contract.v1.voice.settings.update(
            TwilioInsightsContracts.API.V1.Voice.Settings.Request.Update(advancedFeatures: advancedFeatures, voiceTrace: voiceTrace, subaccountSid: subaccountSid)
        )
    }
}
