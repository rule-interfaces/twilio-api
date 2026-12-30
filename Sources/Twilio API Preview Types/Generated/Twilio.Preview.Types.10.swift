public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WirelessSimUsage: Hashable, Sendable, JSON.Coded {
        public var simSid: String?
        public var simUniqueName: String?
        public var accountSid: String?
        public var period: JSON?
        public var commandsUsage: JSON?
        public var commandsCosts: JSON?
        public var dataUsage: JSON?
        public var dataCosts: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            simSid: String? = nil,
            simUniqueName: String? = nil,
            accountSid: String? = nil,
            period: JSON? = nil,
            commandsUsage: JSON? = nil,
            commandsCosts: JSON? = nil,
            dataUsage: JSON? = nil,
            dataCosts: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.simSid = simSid
            self.simUniqueName = simUniqueName
            self.accountSid = accountSid
            self.period = period
            self.commandsUsage = commandsUsage
            self.commandsCosts = commandsCosts
            self.dataUsage = dataUsage
            self.dataCosts = dataCosts
            self.url = url
        }
    }
}
