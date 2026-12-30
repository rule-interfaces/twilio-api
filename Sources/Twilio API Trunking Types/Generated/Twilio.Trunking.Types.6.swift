public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trunking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trunk: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var domainName: String?
        public var disasterRecoveryMethod: Twilio.Trunking.Trunk.DisasterRecoveryMethod?
        public var disasterRecoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var friendlyName: String?
        public var secure: Bool?
        public var recording: JSON?
        public var transferMode: Twilio.Trunking.Trunk.TransferMode?
        public var transferCallerId: Twilio.Trunking.Trunk.TransferCallerId?
        public var cnamLookupEnabled: Bool?
        public var authType: String?
        public var symmetricRtpEnabled: Bool?
        public var authTypeSet: [String]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            domainName: String? = nil,
            disasterRecoveryMethod: Twilio.Trunking.Trunk.DisasterRecoveryMethod? = nil,
            disasterRecoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            secure: Bool? = nil,
            recording: JSON? = nil,
            transferMode: Twilio.Trunking.Trunk.TransferMode? = nil,
            transferCallerId: Twilio.Trunking.Trunk.TransferCallerId? = nil,
            cnamLookupEnabled: Bool? = nil,
            authType: String? = nil,
            symmetricRtpEnabled: Bool? = nil,
            authTypeSet: [String]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.domainName = domainName
            self.disasterRecoveryMethod = disasterRecoveryMethod
            self.disasterRecoveryUrl = disasterRecoveryUrl
            self.friendlyName = friendlyName
            self.secure = secure
            self.recording = recording
            self.transferMode = transferMode
            self.transferCallerId = transferCallerId
            self.cnamLookupEnabled = cnamLookupEnabled
            self.authType = authType
            self.symmetricRtpEnabled = symmetricRtpEnabled
            self.authTypeSet = authTypeSet
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.sid = sid
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Trunking.Trunk.DisasterRecoveryMethod {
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

extension Twilio.Trunking.Trunk.TransferMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disable-all": .disableAll
            case "enable-all": .enableAll
            case "sip-only": .sipOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disableAll: "disable-all"
        case .enableAll: "enable-all"
        case .sipOnly: "sip-only"
        case .other(let value): value
        }
    }
}

extension Twilio.Trunking.Trunk.TransferCallerId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "from-transferee": .fromTransferee
            case "from-transferor": .fromTransferor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fromTransferee: "from-transferee"
        case .fromTransferor: "from-transferor"
        case .other(let value): value
        }
    }
}

extension Twilio.Trunking.Trunk {
    public enum DisasterRecoveryMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Trunking.Trunk {
    public enum TransferMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disableAll
        case enableAll
        case sipOnly
        case other(String)
    }
}

extension Twilio.Trunking.Trunk {
    public enum TransferCallerId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fromTransferee
        case fromTransferor
        case other(String)
    }
}
