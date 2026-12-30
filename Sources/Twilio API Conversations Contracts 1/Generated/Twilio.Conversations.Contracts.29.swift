public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioConversationsContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var configuration: TwilioConversationsContracts1.V1.Configuration { get }
            var conversations: TwilioConversationsContracts1.V1.Conversations { get }
            var conversationWithParticipants: TwilioConversationsContracts1.V1.ConversationWithParticipants { get }
            var credentials: TwilioConversationsContracts1.V1.Credentials { get }
            var participantConversations: TwilioConversationsContracts1.V1.ParticipantConversations { get }
            var roles: TwilioConversationsContracts1.V1.Roles { get }
            var services: TwilioConversationsContracts1.V1.Services { get }
            var users: TwilioConversationsContracts1.V1.Users { get }
        }
    }
}

extension TwilioConversationsContracts1.V1: HTTP.Interface {}
