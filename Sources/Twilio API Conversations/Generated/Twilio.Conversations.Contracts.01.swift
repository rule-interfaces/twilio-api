public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Contracts_2

extension TwilioConversationsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioConversationsContracts1.V1 { get }
            var v2: TwilioConversationsContracts2.V2 { get }
        }
    }
}

extension TwilioConversationsContracts.API: HTTP.Interface {}

extension TwilioConversationsContracts.API {
    public typealias V1 = TwilioConversationsContracts1.V1
}

extension TwilioConversationsContracts.API {
    public typealias V2 = TwilioConversationsContracts2.V2
}
