public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelsSenderUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var status: Twilio.Messaging.V2ChannelsSenderUpdateResponse.Status?
        public var senderId: String?
        public var friendlyName: String?
        public var configuration: Twilio.Messaging.V2ChannelsSenderConfiguration?
        public var webhook: Twilio.Messaging.V2ChannelsSenderWebhook?
        public var profile: Twilio.Messaging.V2ChannelsSenderProfileGenericResponse?
        public var displayNameStatus: Twilio.Messaging.V2ChannelsSenderUpdateResponse.DisplayNameStatus?
        public var properties: Twilio.Messaging.V2ChannelsSenderProperties?
        public var offlineReasons: [Twilio.Messaging.V2ChannelsSenderOfflineReasonsItems?]?
        public var compliance: Twilio.Messaging.V2RcsComplianceResponse?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            sid: String? = nil,
            status: Twilio.Messaging.V2ChannelsSenderUpdateResponse.Status? = nil,
            senderId: String? = nil,
            friendlyName: String? = nil,
            configuration: Twilio.Messaging.V2ChannelsSenderConfiguration? = nil,
            webhook: Twilio.Messaging.V2ChannelsSenderWebhook? = nil,
            profile: Twilio.Messaging.V2ChannelsSenderProfileGenericResponse? = nil,
            displayNameStatus: Twilio.Messaging.V2ChannelsSenderUpdateResponse.DisplayNameStatus? = nil,
            properties: Twilio.Messaging.V2ChannelsSenderProperties? = nil,
            offlineReasons: [Twilio.Messaging.V2ChannelsSenderOfflineReasonsItems?]? = nil,
            compliance: Twilio.Messaging.V2RcsComplianceResponse? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.status = status
            self.senderId = senderId
            self.friendlyName = friendlyName
            self.configuration = configuration
            self.webhook = webhook
            self.profile = profile
            self.displayNameStatus = displayNameStatus
            self.properties = properties
            self.offlineReasons = offlineReasons
            self.compliance = compliance
            self.url = url
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderUpdateResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "ONLINE": .online
            case "OFFLINE": .offline
            case "PENDING_VERIFICATION": .pendingVerification
            case "VERIFYING": .verifying
            case "ONLINE:UPDATING": .onlineUpdating
            case "TWILIO_REVIEW": .twilioReview
            case "DRAFT": .draft
            case "STUBBED": .stubbed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .online: "ONLINE"
        case .offline: "OFFLINE"
        case .pendingVerification: "PENDING_VERIFICATION"
        case .verifying: "VERIFYING"
        case .onlineUpdating: "ONLINE:UPDATING"
        case .twilioReview: "TWILIO_REVIEW"
        case .draft: "DRAFT"
        case .stubbed: "STUBBED"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderUpdateResponse.DisplayNameStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "updating": .updating
            case "no_change": .noChange
            case "pending_review": .pendingReview
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .updating: "updating"
        case .noChange: "no_change"
        case .pendingReview: "pending_review"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderUpdateResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case online
        case offline
        case pendingVerification
        case verifying
        case onlineUpdating
        case twilioReview
        case draft
        case stubbed
        case other(String)
    }
}

extension Twilio.Messaging.V2ChannelsSenderUpdateResponse {
    public enum DisplayNameStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case updating
        case noChange
        case pendingReview
        case error
        case other(String)
    }
}
