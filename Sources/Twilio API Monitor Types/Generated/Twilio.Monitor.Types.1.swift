public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Monitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1AlertInstance: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var alertText: String?
        public var apiVersion: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateGenerated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errorCode: String?
        public var logLevel: String?
        public var moreInfo: String?
        public var requestMethod: Twilio.Monitor.V1AlertInstance.RequestMethod?
        public var requestUrl: String?
        public var requestVariables: String?
        public var resourceSid: String?
        public var responseBody: String?
        public var responseHeaders: String?
        public var sid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var requestHeaders: String?
        public var serviceSid: String?

        public init(
            accountSid: String? = nil,
            alertText: String? = nil,
            apiVersion: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateGenerated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errorCode: String? = nil,
            logLevel: String? = nil,
            moreInfo: String? = nil,
            requestMethod: Twilio.Monitor.V1AlertInstance.RequestMethod? = nil,
            requestUrl: String? = nil,
            requestVariables: String? = nil,
            resourceSid: String? = nil,
            responseBody: String? = nil,
            responseHeaders: String? = nil,
            sid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            requestHeaders: String? = nil,
            serviceSid: String? = nil
        ) {
            self.accountSid = accountSid
            self.alertText = alertText
            self.apiVersion = apiVersion
            self.dateCreated = dateCreated
            self.dateGenerated = dateGenerated
            self.dateUpdated = dateUpdated
            self.errorCode = errorCode
            self.logLevel = logLevel
            self.moreInfo = moreInfo
            self.requestMethod = requestMethod
            self.requestUrl = requestUrl
            self.requestVariables = requestVariables
            self.resourceSid = resourceSid
            self.responseBody = responseBody
            self.responseHeaders = responseHeaders
            self.sid = sid
            self.url = url
            self.requestHeaders = requestHeaders
            self.serviceSid = serviceSid
        }
    }
}

extension Twilio.Monitor.V1AlertInstance.RequestMethod {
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

extension Twilio.Monitor.V1AlertInstance {
    public enum RequestMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
