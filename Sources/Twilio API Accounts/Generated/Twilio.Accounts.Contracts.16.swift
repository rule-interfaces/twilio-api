public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messaging: Messaging.Interface, Sendable {
        public protocol Interface {
            var geoPermissions: TwilioAccountsContracts.API.V1.Messaging.GeoPermissions { get }
            var smsPumpingProtection: TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection { get }
        }
    }
}

extension TwilioAccountsContracts.API.V1.Messaging: HTTP.Interface {}
