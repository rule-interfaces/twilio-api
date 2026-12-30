import Twilio_API_Supersim

extension Examples {
    static let supersim: [String: Reading] = [
        "supersim_v1 supersim.v1.sim.billing_period": reading(Twilio.Supersim.SimBillingPeriod.self),
        "supersim_v1 supersim.v1.esim_profile": reading(Twilio.Supersim.EsimProfile.self),
        "supersim_v1 supersim.v1.fleet": reading(Twilio.Supersim.Fleet.self),
        "supersim_v1 supersim.v1.ip_command": reading(Twilio.Supersim.IpCommand.self),
        "supersim_v1 supersim.v1.network": reading(Twilio.Supersim.Network.self),
        "supersim_v1 supersim.v1.network_access_profile": reading(Twilio.Supersim.NetworkAccessProfile.self),
        "supersim_v1 supersim.v1.network_access_profile.network_access_profile_network": reading(Twilio.Supersim.NetworkAccessProfileNetwork.self),
        "supersim_v1 supersim.v1.settings_update": reading(Twilio.Supersim.SettingsUpdate.self),
        "supersim_v1 supersim.v1.sim": reading(Twilio.Supersim.Sim.self),
        "supersim_v1 supersim.v1.sim.sim_ip_address": reading(Twilio.Supersim.SimIpAddress.self),
        "supersim_v1 supersim.v1.sms_command": reading(Twilio.Supersim.SmsCommand.self),
        "supersim_v1 supersim.v1.usage_record": reading(Twilio.Supersim.UsageRecord.self),
    ]
}
