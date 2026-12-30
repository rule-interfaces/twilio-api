public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPreviewContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Marketplace: Marketplace.Interface, Sendable {
        public protocol Interface {
            var availableAddOns: TwilioPreviewContracts.API.Marketplace.AvailableAddOns { get }
            var installedAddOns: TwilioPreviewContracts.API.Marketplace.InstalledAddOns { get }
        }
    }
}

extension TwilioPreviewContracts.API.Marketplace: HTTP.Interface {}
