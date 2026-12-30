public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V1.Porting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Portability: Portability.Interface, Sendable {
        public protocol Interface {
            var phoneNumber: TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber { get }
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting.Portability: HTTP.Interface {}
