public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVoiceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DialingPermissions: DialingPermissions.Interface, Sendable {
        public protocol Interface {
            var countries: TwilioVoiceContracts.API.V1.DialingPermissions.Countries { get }
            var bulkCountryUpdates: TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates { get }
        }
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions: HTTP.Interface {}
