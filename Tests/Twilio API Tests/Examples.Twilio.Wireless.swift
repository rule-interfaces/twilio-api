import Twilio_API_Wireless

extension Examples {
    static let wireless: [String: Reading] = [
        "wireless_v1 wireless.v1.account_usage_record": reading(Twilio.Wireless.AccountUsageRecord.self),
        "wireless_v1 wireless.v1.command": reading(Twilio.Wireless.Command.self),
        "wireless_v1 wireless.v1.sim.data_session": reading(Twilio.Wireless.SimDataSession.self),
        "wireless_v1 wireless.v1.rate_plan": reading(Twilio.Wireless.RatePlan.self),
        "wireless_v1 wireless.v1.sim": reading(Twilio.Wireless.Sim.self),
        "wireless_v1 wireless.v1.sim.usage_record": reading(Twilio.Wireless.SimUsageRecord.self),
    ]
}
