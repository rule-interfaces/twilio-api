public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fleet: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var sid: String?
        public var uniqueName: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dataEnabled: Bool?
        public var dataLimit: Int64?
        public var dataMetering: String?
        public var smsCommandsEnabled: Bool?
        public var smsCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsCommandsMethod: Twilio.Supersim.Fleet.SmsCommandsMethod?
        public var networkAccessProfileSid: String?
        public var ipCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var ipCommandsMethod: Twilio.Supersim.Fleet.IpCommandsMethod?

        public init(
            accountSid: String? = nil,
            sid: String? = nil,
            uniqueName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dataEnabled: Bool? = nil,
            dataLimit: Int64? = nil,
            dataMetering: String? = nil,
            smsCommandsEnabled: Bool? = nil,
            smsCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsCommandsMethod: Twilio.Supersim.Fleet.SmsCommandsMethod? = nil,
            networkAccessProfileSid: String? = nil,
            ipCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ipCommandsMethod: Twilio.Supersim.Fleet.IpCommandsMethod? = nil
        ) {
            self.accountSid = accountSid
            self.sid = sid
            self.uniqueName = uniqueName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.dataEnabled = dataEnabled
            self.dataLimit = dataLimit
            self.dataMetering = dataMetering
            self.smsCommandsEnabled = smsCommandsEnabled
            self.smsCommandsUrl = smsCommandsUrl
            self.smsCommandsMethod = smsCommandsMethod
            self.networkAccessProfileSid = networkAccessProfileSid
            self.ipCommandsUrl = ipCommandsUrl
            self.ipCommandsMethod = ipCommandsMethod
        }
    }
}

extension Twilio.Supersim.Fleet.SmsCommandsMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.Fleet.IpCommandsMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.Fleet {
    public enum SmsCommandsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Supersim.Fleet {
    public enum IpCommandsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
