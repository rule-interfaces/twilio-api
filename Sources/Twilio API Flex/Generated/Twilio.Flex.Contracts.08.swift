public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PluginService: PluginService.Interface, Sendable {
        public protocol Interface {
            var configurations: TwilioFlexContracts.API.V1.PluginService.Configurations { get }
            var plugins: TwilioFlexContracts.API.V1.PluginService.Plugins { get }
            var releases: TwilioFlexContracts.API.V1.PluginService.Releases { get }
        }
    }
}

extension TwilioFlexContracts.API.V1.PluginService: HTTP.Interface {}
