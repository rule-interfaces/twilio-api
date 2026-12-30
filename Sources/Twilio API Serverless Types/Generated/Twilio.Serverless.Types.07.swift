public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Serverless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceEnvironmentLog: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var environmentSid: String?
        public var buildSid: String?
        public var deploymentSid: String?
        public var functionSid: String?
        public var requestSid: String?
        public var level: String?
        public var message: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            environmentSid: String? = nil,
            buildSid: String? = nil,
            deploymentSid: String? = nil,
            functionSid: String? = nil,
            requestSid: String? = nil,
            level: String? = nil,
            message: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.environmentSid = environmentSid
            self.buildSid = buildSid
            self.deploymentSid = deploymentSid
            self.functionSid = functionSid
            self.requestSid = requestSid
            self.level = level
            self.message = message
            self.dateCreated = dateCreated
            self.url = url
        }
    }
}
