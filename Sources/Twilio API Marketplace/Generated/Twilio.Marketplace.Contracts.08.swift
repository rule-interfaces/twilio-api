public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMarketplaceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var availableAddOns: TwilioMarketplaceContracts.API.V1.AvailableAddOns { get }
            var installedAddOns: TwilioMarketplaceContracts.API.V1.InstalledAddOns { get }
            var referralConversion: TwilioMarketplaceContracts.API.V1.ReferralConversion { get }
            var listings: TwilioMarketplaceContracts.API.V1.Listings { get }
            var listing: TwilioMarketplaceContracts.API.V1.Listing { get }
        }
    }
}

extension TwilioMarketplaceContracts.API.V1: HTTP.Interface {}
