public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var numSegments: String?
        public var direction: Twilio.Message.Direction?
        public var from: String?
        public var to: String?
        public var dateUpdated: String?
        public var price: String?
        public var errorMessage: String?
        public var uri: String?
        public var accountSid: String?
        public var numMedia: String?
        public var status: Twilio.Message.Status?
        public var messagingServiceSid: String?
        public var sid: String?
        public var dateSent: String?
        public var dateCreated: String?
        public var errorCode: Int64?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var apiVersion: String?
        public var subresourceUris: JSON?

        public init(
            body: String? = nil,
            numSegments: String? = nil,
            direction: Twilio.Message.Direction? = nil,
            from: String? = nil,
            to: String? = nil,
            dateUpdated: String? = nil,
            price: String? = nil,
            errorMessage: String? = nil,
            uri: String? = nil,
            accountSid: String? = nil,
            numMedia: String? = nil,
            status: Twilio.Message.Status? = nil,
            messagingServiceSid: String? = nil,
            sid: String? = nil,
            dateSent: String? = nil,
            dateCreated: String? = nil,
            errorCode: Int64? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            apiVersion: String? = nil,
            subresourceUris: JSON? = nil
        ) {
            self.body = body
            self.numSegments = numSegments
            self.direction = direction
            self.from = from
            self.to = to
            self.dateUpdated = dateUpdated
            self.price = price
            self.errorMessage = errorMessage
            self.uri = uri
            self.accountSid = accountSid
            self.numMedia = numMedia
            self.status = status
            self.messagingServiceSid = messagingServiceSid
            self.sid = sid
            self.dateSent = dateSent
            self.dateCreated = dateCreated
            self.errorCode = errorCode
            self.priceUnit = priceUnit
            self.apiVersion = apiVersion
            self.subresourceUris = subresourceUris
        }
    }
}

extension Twilio.Message.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound-api": .outboundApi
            case "outbound-call": .outboundCall
            case "outbound-reply": .outboundReply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outboundApi: "outbound-api"
        case .outboundCall: "outbound-call"
        case .outboundReply: "outbound-reply"
        case .other(let value): value
        }
    }
}

extension Twilio.Message.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "sending": .sending
            case "sent": .sent
            case "failed": .failed
            case "delivered": .delivered
            case "undelivered": .undelivered
            case "receiving": .receiving
            case "received": .received
            case "accepted": .accepted
            case "scheduled": .scheduled
            case "read": .read
            case "partially_delivered": .partiallyDelivered
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .sending: "sending"
        case .sent: "sent"
        case .failed: "failed"
        case .delivered: "delivered"
        case .undelivered: "undelivered"
        case .receiving: "receiving"
        case .received: "received"
        case .accepted: "accepted"
        case .scheduled: "scheduled"
        case .read: "read"
        case .partiallyDelivered: "partially_delivered"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Twilio.Message {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outboundApi
        case outboundCall
        case outboundReply
        case other(String)
    }
}

extension Twilio.Message {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case sending
        case sent
        case failed
        case delivered
        case undelivered
        case receiving
        case received
        case accepted
        case scheduled
        case read
        case partiallyDelivered
        case canceled
        case other(String)
    }
}
