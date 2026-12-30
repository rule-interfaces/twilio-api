public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Porting: Porting.Interface, Sendable {
        public protocol Interface {
            var portIn: TwilioNumbersContracts.API.V1.Porting.PortIn { get }
            var portability: TwilioNumbersContracts.API.V1.Porting.Portability { get }
            var configuration: TwilioNumbersContracts.API.V1.Porting.Configuration { get }
        }
    }
}

extension TwilioNumbersContracts.API.V1.Porting: HTTP.Interface {}
