import Twilio_API_Webhooks

extension Examples {
    static let webhooks: [String: Reading] = [
        "webhooks_v1 AuthProfileList": reading(Twilio.Webhooks.AuthProfileList.self),
        "webhooks_v1 AuthProfile": reading(Twilio.Webhooks.AuthProfile.self),
        "webhooks_v1 SettingsList": reading(Twilio.Webhooks.SettingsList.self),
        "webhooks_v1 Setting": reading(Twilio.Webhooks.Setting.self),
        "webhooks_v1 RulesList": reading(Twilio.Webhooks.RulesList.self),
        "webhooks_v1 Rule": reading(Twilio.Webhooks.Rule.self),
        "webhooks_v1 OperationsList": reading(Twilio.Webhooks.OperationsList.self),
        "webhooks_v1 Operation": reading(Twilio.Webhooks.Operation.self),
        "webhooks_v1 TestResult": reading(Twilio.Webhooks.TestResult.self),
        "webhooks_v1 EdgeZonesList": reading(Twilio.Webhooks.EdgeZonesList.self),
    ]
}
