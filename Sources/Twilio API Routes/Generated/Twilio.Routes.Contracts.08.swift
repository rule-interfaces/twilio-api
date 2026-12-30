public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioRoutesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v2: TwilioRoutesContracts.API.V2 { get }
            var v3: TwilioRoutesContracts.API.V3 { get }
        }
    }
}

extension TwilioRoutesContracts.API: HTTP.Interface {}
