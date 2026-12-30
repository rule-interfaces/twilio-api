public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioWirelessContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var usageRecords: TwilioWirelessContracts.API.V1.UsageRecords { get }
            var commands: TwilioWirelessContracts.API.V1.Commands { get }
            var sims: TwilioWirelessContracts.API.V1.Sims { get }
            var ratePlans: TwilioWirelessContracts.API.V1.RatePlans { get }
        }
    }
}

extension TwilioWirelessContracts.API.V1: HTTP.Interface {}
