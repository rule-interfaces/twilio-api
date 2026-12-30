public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioVerifyContracts.API.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Passkeys: Passkeys.Interface, Sendable {
        public protocol Interface {
            var verifyFactor: TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor { get }
            var factors: TwilioVerifyContracts.API.V2.Services.Passkeys.Factors { get }
            var challenges: TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges { get }
            var approveChallenge: TwilioVerifyContracts.API.V2.Services.Passkeys.ApproveChallenge { get }
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Passkeys: HTTP.Interface {}
