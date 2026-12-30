public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioLookupsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var phoneNumbers: TwilioLookupsContracts.API.V1.PhoneNumbers { get }
        }
    }
}

extension TwilioLookupsContracts.API.V1: HTTP.Interface {}
