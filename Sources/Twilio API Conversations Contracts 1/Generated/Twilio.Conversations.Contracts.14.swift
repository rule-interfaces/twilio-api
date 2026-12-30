import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1.Services.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notifications: Notifications.Interface, Sendable {
        public protocol Interface {
            func get(chatServiceSid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfigurationServiceNotification
            func update(
                chatServiceSid: String,
                _ request: TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfigurationServiceNotification
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Notifications: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Configuration/Notifications"
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Configuration/Notifications"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Notifications {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("LogEnabled")
        public var logEnabled: Bool?
        @Named("NewMessage.Enabled")
        public var newMessageEnabled: Bool?
        @Named("NewMessage.Template")
        public var newMessageTemplate: String?
        @Named("NewMessage.Sound")
        public var newMessageSound: String?
        @Named("NewMessage.BadgeCountEnabled")
        public var newMessageBadgeCountEnabled: Bool?
        @Named("AddedToConversation.Enabled")
        public var addedToConversationEnabled: Bool?
        @Named("AddedToConversation.Template")
        public var addedToConversationTemplate: String?
        @Named("AddedToConversation.Sound")
        public var addedToConversationSound: String?
        @Named("RemovedFromConversation.Enabled")
        public var removedFromConversationEnabled: Bool?
        @Named("RemovedFromConversation.Template")
        public var removedFromConversationTemplate: String?
        @Named("RemovedFromConversation.Sound")
        public var removedFromConversationSound: String?
        @Named("NewMessage.WithMedia.Enabled")
        public var newMessageWithMediaEnabled: Bool?
        @Named("NewMessage.WithMedia.Template")
        public var newMessageWithMediaTemplate: String?

        public init(
            logEnabled: Bool? = nil,
            newMessageEnabled: Bool? = nil,
            newMessageTemplate: String? = nil,
            newMessageSound: String? = nil,
            newMessageBadgeCountEnabled: Bool? = nil,
            addedToConversationEnabled: Bool? = nil,
            addedToConversationTemplate: String? = nil,
            addedToConversationSound: String? = nil,
            removedFromConversationEnabled: Bool? = nil,
            removedFromConversationTemplate: String? = nil,
            removedFromConversationSound: String? = nil,
            newMessageWithMediaEnabled: Bool? = nil,
            newMessageWithMediaTemplate: String? = nil
        ) {
            self.logEnabled = logEnabled
            self.newMessageEnabled = newMessageEnabled
            self.newMessageTemplate = newMessageTemplate
            self.newMessageSound = newMessageSound
            self.newMessageBadgeCountEnabled = newMessageBadgeCountEnabled
            self.addedToConversationEnabled = addedToConversationEnabled
            self.addedToConversationTemplate = addedToConversationTemplate
            self.addedToConversationSound = addedToConversationSound
            self.removedFromConversationEnabled = removedFromConversationEnabled
            self.removedFromConversationTemplate = removedFromConversationTemplate
            self.removedFromConversationSound = removedFromConversationSound
            self.newMessageWithMediaEnabled = newMessageWithMediaEnabled
            self.newMessageWithMediaTemplate = newMessageWithMediaTemplate
        }
    }
}
