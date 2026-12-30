public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var channels: TwilioFlexContracts.API.V1.Channels { get }
            var configuration: TwilioFlexContracts.API.V1.Configuration { get }
            var pluginService: TwilioFlexContracts.API.V1.PluginService { get }
            var flexFlows: TwilioFlexContracts.API.V1.FlexFlows { get }
            var insights: TwilioFlexContracts.API.V1.Insights { get }
            var interactions: TwilioFlexContracts.API.V1.Interactions { get }
            var account: TwilioFlexContracts.API.V1.Account { get }
            var webChannels: TwilioFlexContracts.API.V1.WebChannels { get }
        }
    }
}

extension TwilioFlexContracts.API.V1: HTTP.Interface {}
