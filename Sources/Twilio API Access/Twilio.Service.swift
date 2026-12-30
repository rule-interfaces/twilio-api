public import Twilio

extension Twilio {
    @frozen public enum Service: String, Hashable, Sendable, CaseIterable {
        case accounts
        case api
        case bulkexports
        case chat
        case content
        case conversations
        case events
        case flex = "flex-api"
        case frontline = "frontline-api"
        case iam
        case insights
        case intelligence
        case ipMessaging = "ip-messaging"
        case knowledge
        case lookups
        case marketplace
        case memory
        case messaging
        case monitor
        case notify
        case numbers
        case oauth
        case organizations = "preview-iam"
        case preview
        case pricing
        case proxy
        case routes
        case serverless
        case studio
        case supersim
        case sync
        case taskrouter
        case trunking
        case trusthub
        case verify
        case video
        case voice
        case webhooks
        case wireless
    }
}
