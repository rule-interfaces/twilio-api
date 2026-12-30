public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallNotificationInstance: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var callSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var errorCode: String?
        public var log: String?
        public var messageDate: String?
        public var messageText: String?
        public var moreInfo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var requestMethod: Twilio.CallNotificationInstance.RequestMethod?
        public var requestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var requestVariables: String?
        public var responseBody: String?
        public var responseHeaders: String?
        public var sid: String?
        public var uri: String?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            callSid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            errorCode: String? = nil,
            log: String? = nil,
            messageDate: String? = nil,
            messageText: String? = nil,
            moreInfo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            requestMethod: Twilio.CallNotificationInstance.RequestMethod? = nil,
            requestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            requestVariables: String? = nil,
            responseBody: String? = nil,
            responseHeaders: String? = nil,
            sid: String? = nil,
            uri: String? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.callSid = callSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.errorCode = errorCode
            self.log = log
            self.messageDate = messageDate
            self.messageText = messageText
            self.moreInfo = moreInfo
            self.requestMethod = requestMethod
            self.requestUrl = requestUrl
            self.requestVariables = requestVariables
            self.responseBody = responseBody
            self.responseHeaders = responseHeaders
            self.sid = sid
            self.uri = uri
        }
    }
}

extension Twilio.CallNotificationInstance.RequestMethod {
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

extension Twilio.CallNotificationInstance {
    public enum RequestMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
