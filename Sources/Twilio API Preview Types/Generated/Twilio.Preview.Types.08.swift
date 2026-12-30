public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WirelessCommand: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var deviceSid: String?
        public var simSid: String?
        public var command: String?
        public var commandMode: String?
        public var status: String?
        public var direction: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            deviceSid: String? = nil,
            simSid: String? = nil,
            command: String? = nil,
            commandMode: String? = nil,
            status: String? = nil,
            direction: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.deviceSid = deviceSid
            self.simSid = simSid
            self.command = command
            self.commandMode = commandMode
            self.status = status
            self.direction = direction
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}
