public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShortCodes: ShortCodes.Interface, Sendable {
        public protocol Interface {
            var applications: TwilioNumbersContracts.API.V2.ShortCodes.Applications { get }
        }
    }
}

extension TwilioNumbersContracts.API.V2.ShortCodes: HTTP.Interface {}
