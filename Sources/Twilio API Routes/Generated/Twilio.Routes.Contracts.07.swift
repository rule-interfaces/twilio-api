public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioRoutesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var phoneNumbers: TwilioRoutesContracts.API.V3.PhoneNumbers { get }
            var shortCodes: TwilioRoutesContracts.API.V3.ShortCodes { get }
        }
    }
}

extension TwilioRoutesContracts.API.V3: HTTP.Interface {}
