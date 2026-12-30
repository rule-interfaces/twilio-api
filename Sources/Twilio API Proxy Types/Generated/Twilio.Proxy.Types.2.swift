public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Proxy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSessionParticipantMessageInteraction: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var sessionSid: String?
        public var serviceSid: String?
        public var accountSid: String?
        public var data: String?
        public var type: Twilio.Proxy.ServiceSessionParticipantMessageInteraction.TypeValue?
        public var participantSid: String?
        public var inboundParticipantSid: String?
        public var inboundResourceSid: String?
        public var inboundResourceStatus: Twilio.Proxy.ServiceSessionParticipantMessageInteraction.InboundResourceStatus?
        public var inboundResourceType: String?
        public var inboundResourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var outboundParticipantSid: String?
        public var outboundResourceSid: String?
        public var outboundResourceStatus: Twilio.Proxy.ServiceSessionParticipantMessageInteraction.OutboundResourceStatus?
        public var outboundResourceType: String?
        public var outboundResourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            sessionSid: String? = nil,
            serviceSid: String? = nil,
            accountSid: String? = nil,
            data: String? = nil,
            type: Twilio.Proxy.ServiceSessionParticipantMessageInteraction.TypeValue? = nil,
            participantSid: String? = nil,
            inboundParticipantSid: String? = nil,
            inboundResourceSid: String? = nil,
            inboundResourceStatus: Twilio.Proxy.ServiceSessionParticipantMessageInteraction.InboundResourceStatus? = nil,
            inboundResourceType: String? = nil,
            inboundResourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            outboundParticipantSid: String? = nil,
            outboundResourceSid: String? = nil,
            outboundResourceStatus: Twilio.Proxy.ServiceSessionParticipantMessageInteraction.OutboundResourceStatus? = nil,
            outboundResourceType: String? = nil,
            outboundResourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.sessionSid = sessionSid
            self.serviceSid = serviceSid
            self.accountSid = accountSid
            self.data = data
            self.type = type
            self.participantSid = participantSid
            self.inboundParticipantSid = inboundParticipantSid
            self.inboundResourceSid = inboundResourceSid
            self.inboundResourceStatus = inboundResourceStatus
            self.inboundResourceType = inboundResourceType
            self.inboundResourceUrl = inboundResourceUrl
            self.outboundParticipantSid = outboundParticipantSid
            self.outboundResourceSid = outboundResourceSid
            self.outboundResourceStatus = outboundResourceStatus
            self.outboundResourceType = outboundResourceType
            self.outboundResourceUrl = outboundResourceUrl
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Proxy.ServiceSessionParticipantMessageInteraction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "message": .message
            case "voice": .voice
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .message: "message"
        case .voice: "voice"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Twilio.Proxy.ServiceSessionParticipantMessageInteraction.InboundResourceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "answered": .answered
            case "busy": .busy
            case "canceled": .canceled
            case "completed": .completed
            case "deleted": .deleted
            case "delivered": .delivered
            case "delivery-unknown": .deliveryUnknown
            case "failed": .failed
            case "in-progress": .inProgress
            case "initiated": .initiated
            case "no-answer": .noAnswer
            case "queued": .queued
            case "received": .received
            case "receiving": .receiving
            case "ringing": .ringing
            case "scheduled": .scheduled
            case "sending": .sending
            case "sent": .sent
            case "undelivered": .undelivered
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .answered: "answered"
        case .busy: "busy"
        case .canceled: "canceled"
        case .completed: "completed"
        case .deleted: "deleted"
        case .delivered: "delivered"
        case .deliveryUnknown: "delivery-unknown"
        case .failed: "failed"
        case .inProgress: "in-progress"
        case .initiated: "initiated"
        case .noAnswer: "no-answer"
        case .queued: "queued"
        case .received: "received"
        case .receiving: "receiving"
        case .ringing: "ringing"
        case .scheduled: "scheduled"
        case .sending: "sending"
        case .sent: "sent"
        case .undelivered: "undelivered"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Twilio.Proxy.ServiceSessionParticipantMessageInteraction.OutboundResourceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "answered": .answered
            case "busy": .busy
            case "canceled": .canceled
            case "completed": .completed
            case "deleted": .deleted
            case "delivered": .delivered
            case "delivery-unknown": .deliveryUnknown
            case "failed": .failed
            case "in-progress": .inProgress
            case "initiated": .initiated
            case "no-answer": .noAnswer
            case "queued": .queued
            case "received": .received
            case "receiving": .receiving
            case "ringing": .ringing
            case "scheduled": .scheduled
            case "sending": .sending
            case "sent": .sent
            case "undelivered": .undelivered
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .answered: "answered"
        case .busy: "busy"
        case .canceled: "canceled"
        case .completed: "completed"
        case .deleted: "deleted"
        case .delivered: "delivered"
        case .deliveryUnknown: "delivery-unknown"
        case .failed: "failed"
        case .inProgress: "in-progress"
        case .initiated: "initiated"
        case .noAnswer: "no-answer"
        case .queued: "queued"
        case .received: "received"
        case .receiving: "receiving"
        case .ringing: "ringing"
        case .scheduled: "scheduled"
        case .sending: "sending"
        case .sent: "sent"
        case .undelivered: "undelivered"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Twilio.Proxy.ServiceSessionParticipantMessageInteraction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case message
        case voice
        case unknown
        case other(String)
    }
}

extension Twilio.Proxy.ServiceSessionParticipantMessageInteraction {
    public enum InboundResourceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case answered
        case busy
        case canceled
        case completed
        case deleted
        case delivered
        case deliveryUnknown
        case failed
        case inProgress
        case initiated
        case noAnswer
        case queued
        case received
        case receiving
        case ringing
        case scheduled
        case sending
        case sent
        case undelivered
        case unknown
        case other(String)
    }
}

extension Twilio.Proxy.ServiceSessionParticipantMessageInteraction {
    public enum OutboundResourceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case answered
        case busy
        case canceled
        case completed
        case deleted
        case delivered
        case deliveryUnknown
        case failed
        case inProgress
        case initiated
        case noAnswer
        case queued
        case received
        case receiving
        case ringing
        case scheduled
        case sending
        case sent
        case undelivered
        case unknown
        case other(String)
    }
}
