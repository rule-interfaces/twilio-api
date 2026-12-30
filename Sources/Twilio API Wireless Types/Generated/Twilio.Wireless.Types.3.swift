public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Wireless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimDataSession: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var simSid: String?
        public var accountSid: String?
        public var radioLink: String?
        public var operatorMcc: String?
        public var operatorMnc: String?
        public var operatorCountry: String?
        public var operatorName: String?
        public var cellId: String?
        public var cellLocationEstimate: JSON?
        public var packetsUploaded: Int64?
        public var packetsDownloaded: Int64?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var imei: String?

        public init(
            sid: String? = nil,
            simSid: String? = nil,
            accountSid: String? = nil,
            radioLink: String? = nil,
            operatorMcc: String? = nil,
            operatorMnc: String? = nil,
            operatorCountry: String? = nil,
            operatorName: String? = nil,
            cellId: String? = nil,
            cellLocationEstimate: JSON? = nil,
            packetsUploaded: Int64? = nil,
            packetsDownloaded: Int64? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            imei: String? = nil
        ) {
            self.sid = sid
            self.simSid = simSid
            self.accountSid = accountSid
            self.radioLink = radioLink
            self.operatorMcc = operatorMcc
            self.operatorMnc = operatorMnc
            self.operatorCountry = operatorCountry
            self.operatorName = operatorName
            self.cellId = cellId
            self.cellLocationEstimate = cellLocationEstimate
            self.packetsUploaded = packetsUploaded
            self.packetsDownloaded = packetsDownloaded
            self.lastUpdated = lastUpdated
            self.start = start
            self.end = end
            self.imei = imei
        }
    }
}
