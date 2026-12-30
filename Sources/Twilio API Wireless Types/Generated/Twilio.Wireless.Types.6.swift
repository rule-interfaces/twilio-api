public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Wireless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RatePlan: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var uniqueName: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var dataEnabled: Bool?
        public var dataMetering: String?
        public var dataLimit: Int64?
        public var messagingEnabled: Bool?
        public var voiceEnabled: Bool?
        public var nationalRoamingEnabled: Bool?
        public var nationalRoamingDataLimit: Int64?
        public var internationalRoaming: [String]?
        public var internationalRoamingDataLimit: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            uniqueName: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            dataEnabled: Bool? = nil,
            dataMetering: String? = nil,
            dataLimit: Int64? = nil,
            messagingEnabled: Bool? = nil,
            voiceEnabled: Bool? = nil,
            nationalRoamingEnabled: Bool? = nil,
            nationalRoamingDataLimit: Int64? = nil,
            internationalRoaming: [String]? = nil,
            internationalRoamingDataLimit: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.uniqueName = uniqueName
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.dataEnabled = dataEnabled
            self.dataMetering = dataMetering
            self.dataLimit = dataLimit
            self.messagingEnabled = messagingEnabled
            self.voiceEnabled = voiceEnabled
            self.nationalRoamingEnabled = nationalRoamingEnabled
            self.nationalRoamingDataLimit = nationalRoamingDataLimit
            self.internationalRoaming = internationalRoaming
            self.internationalRoamingDataLimit = internationalRoamingDataLimit
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}
