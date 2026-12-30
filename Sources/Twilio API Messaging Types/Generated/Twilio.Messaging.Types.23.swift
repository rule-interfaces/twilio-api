public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelsSenderResponse: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var status: Twilio.Messaging.V2ChannelsSenderResponse.Status?
        public var senderId: String?
        public var friendlyName: String?
        public var configuration: Twilio.Messaging.V2ChannelsSenderConfiguration?
        public var webhook: Twilio.Messaging.V2ChannelsSenderWebhook?
        public var profile: Twilio.Messaging.V2ChannelsSenderProfileGenericResponse?
        public var pendingDisplayName: String?
        public var pendingDisplayNameStatus: Twilio.Messaging.V2ChannelsSenderResponse.PendingDisplayNameStatus?
        public var pendingDisplayNameStatusDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var properties: Twilio.Messaging.V2ChannelsSenderProperties?
        public var offlineReasons: [Twilio.Messaging.V2ChannelsSenderOfflineReasonsItems?]?
        public var compliance: Twilio.Messaging.V2RcsComplianceResponse?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            sid: String? = nil,
            status: Twilio.Messaging.V2ChannelsSenderResponse.Status? = nil,
            senderId: String? = nil,
            friendlyName: String? = nil,
            configuration: Twilio.Messaging.V2ChannelsSenderConfiguration? = nil,
            webhook: Twilio.Messaging.V2ChannelsSenderWebhook? = nil,
            profile: Twilio.Messaging.V2ChannelsSenderProfileGenericResponse? = nil,
            pendingDisplayName: String? = nil,
            pendingDisplayNameStatus: Twilio.Messaging.V2ChannelsSenderResponse.PendingDisplayNameStatus? = nil,
            pendingDisplayNameStatusDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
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
            self.pendingDisplayName = pendingDisplayName
            self.pendingDisplayNameStatus = pendingDisplayNameStatus
            self.pendingDisplayNameStatusDate = pendingDisplayNameStatusDate
            self.properties = properties
            self.offlineReasons = offlineReasons
            self.compliance = compliance
            self.url = url
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderResponse.Status {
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

extension Twilio.Messaging.V2ChannelsSenderResponse.PendingDisplayNameStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_REVIEW": .pendingReview
            case "APPROVED": .approved
            case "DECLINED": .declined
            case "PIN_MISMATCH": .pinMismatch
            case "REGISTRATION_FAILED": .registrationFailed
            case "EXPIRED": .expired
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingReview: "PENDING_REVIEW"
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .pinMismatch: "PIN_MISMATCH"
        case .registrationFailed: "REGISTRATION_FAILED"
        case .expired: "EXPIRED"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2ChannelsSenderResponse {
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

extension Twilio.Messaging.V2ChannelsSenderResponse {
    public enum PendingDisplayNameStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingReview
        case approved
        case declined
        case pinMismatch
        case registrationFailed
        case expired
        case completed
        case other(String)
    }
}
