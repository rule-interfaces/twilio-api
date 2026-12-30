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
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreregisteredUsa2p: PreregisteredUsa2p.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p.Request.Create) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ExternalCampaign
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services/PreregisteredUsa2p"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p.Request.Create.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CampaignId")
        public var campaignId: String
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String
        @Named("CnpMigration")
        public var cnpMigration: Bool?

        public init(campaignId: String, messagingServiceSid: String, cnpMigration: Bool? = nil) {
            self.campaignId = campaignId
            self.messagingServiceSid = messagingServiceSid
            self.cnpMigration = cnpMigration
        }
    }
}
