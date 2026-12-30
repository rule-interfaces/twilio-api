public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioRoutesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var phoneNumbers: TwilioRoutesContracts.API.V2.PhoneNumbers { get }
            var sipDomains: TwilioRoutesContracts.API.V2.SipDomains { get }
            var trunks: TwilioRoutesContracts.API.V2.Trunks { get }
        }
    }
}

extension TwilioRoutesContracts.API.V2: HTTP.Interface {}
