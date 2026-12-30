public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVoiceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var archives: TwilioVoiceContracts.API.V1.Archives { get }
            var byocTrunks: TwilioVoiceContracts.API.V1.ByocTrunks { get }
            var connectionPolicies: TwilioVoiceContracts.API.V1.ConnectionPolicies { get }
            var dialingPermissions: TwilioVoiceContracts.API.V1.DialingPermissions { get }
            var settings: TwilioVoiceContracts.API.V1.Settings { get }
            var ipRecords: TwilioVoiceContracts.API.V1.IpRecords { get }
            var sourceIpMappings: TwilioVoiceContracts.API.V1.SourceIpMappings { get }
        }
    }
}

extension TwilioVoiceContracts.API.V1: HTTP.Interface {}
