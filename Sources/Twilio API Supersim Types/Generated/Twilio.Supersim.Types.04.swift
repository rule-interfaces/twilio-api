public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsimProfile: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var iccid: String?
        public var simSid: String?
        public var status: Twilio.Supersim.EsimProfile.Status?
        public var eid: String?
        public var smdpPlusAddress: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var matchingId: String?
        public var activationCode: String?
        public var errorCode: String?
        public var errorMessage: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            iccid: String? = nil,
            simSid: String? = nil,
            status: Twilio.Supersim.EsimProfile.Status? = nil,
            eid: String? = nil,
            smdpPlusAddress: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            matchingId: String? = nil,
            activationCode: String? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.iccid = iccid
            self.simSid = simSid
            self.status = status
            self.eid = eid
            self.smdpPlusAddress = smdpPlusAddress
            self.matchingId = matchingId
            self.activationCode = activationCode
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Supersim.EsimProfile.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "reserving": .reserving
            case "available": .available
            case "downloaded": .downloaded
            case "installed": .installed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .reserving: "reserving"
        case .available: "available"
        case .downloaded: "downloaded"
        case .installed: "installed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.EsimProfile {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case reserving
        case available
        case downloaded
        case installed
        case failed
        case other(String)
    }
}
