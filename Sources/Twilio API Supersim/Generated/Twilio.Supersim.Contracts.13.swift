public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSupersimContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var sims: TwilioSupersimContracts.API.V1.Sims { get }
            var eSimProfiles: TwilioSupersimContracts.API.V1.ESimProfiles { get }
            var fleets: TwilioSupersimContracts.API.V1.Fleets { get }
            var ipCommands: TwilioSupersimContracts.API.V1.IpCommands { get }
            var networks: TwilioSupersimContracts.API.V1.Networks { get }
            var networkAccessProfiles: TwilioSupersimContracts.API.V1.NetworkAccessProfiles { get }
            var settingsUpdates: TwilioSupersimContracts.API.V1.SettingsUpdates { get }
            var smsCommands: TwilioSupersimContracts.API.V1.SmsCommands { get }
            var usageRecords: TwilioSupersimContracts.API.V1.UsageRecords { get }
        }
    }
}

extension TwilioSupersimContracts.API.V1: HTTP.Interface {}
