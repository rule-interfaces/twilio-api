import Twilio_API_Marketplace

extension Examples {
    static let marketplace: [String: Reading] = [
        "marketplace_v1 marketplace.v1.available_add_on": reading(Twilio.Marketplace.AvailableAddOn.self),
        "marketplace_v1 marketplace.v1.available_add_on.available_add_on_extension": reading(Twilio.Marketplace.AvailableAddOnExtension.self),
        "marketplace_v1 marketplace.v1.installed_add_on": reading(Twilio.Marketplace.InstalledAddOn.self),
        "marketplace_v1 marketplace.v1.installed_add_on.installed_add_on_extension": reading(Twilio.Marketplace.InstalledAddOnExtension.self),
        "marketplace_v1 marketplace.v1.installed_add_on.installed_add_on_usage": reading(Twilio.Marketplace.InstalledAddOnUsage.self),
        "marketplace_v1 marketplace.v1.referral_conversion": reading(Twilio.Marketplace.ReferralConversion.self),
        "marketplace_v1 marketplace.v1.module_data_management": reading(Twilio.Marketplace.ModuleDataManagement.self),
    ]
}
