import Twilio_API_Preview

extension Examples {
    static let preview: [String: Reading] = [
        "preview preview.hosted_numbers.authorization_document": reading(Twilio.Preview.HostedNumbersAuthorizationDocument.self),
        "preview preview.hosted_numbers.authorization_document.dependent_hosted_number_order": reading(Twilio.Preview.HostedNumbersAuthorizationDocumentDependentHostedNumberOrder.self),
        "preview preview.hosted_numbers.hosted_number_order": reading(Twilio.Preview.HostedNumbersHostedNumberOrder.self),
        "preview preview.marketplace.available_add_on": reading(Twilio.Preview.MarketplaceAvailableAddOn.self),
        "preview preview.marketplace.available_add_on.available_add_on_extension": reading(Twilio.Preview.MarketplaceAvailableAddOnExtension.self),
        "preview preview.marketplace.installed_add_on": reading(Twilio.Preview.MarketplaceInstalledAddOn.self),
        "preview preview.marketplace.installed_add_on.installed_add_on_extension": reading(Twilio.Preview.MarketplaceInstalledAddOnExtension.self),
        "preview preview.wireless.command": reading(Twilio.Preview.WirelessCommand.self),
        "preview preview.wireless.rate_plan": reading(Twilio.Preview.WirelessRatePlan.self),
        "preview preview.wireless.sim": reading(Twilio.Preview.WirelessSim.self),
        "preview preview.wireless.sim.usage": reading(Twilio.Preview.WirelessSimUsage.self),
    ]
}
