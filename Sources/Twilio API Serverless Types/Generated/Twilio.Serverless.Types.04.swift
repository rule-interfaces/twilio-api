public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Serverless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceBuildStatusDetails: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var status: Twilio.Serverless.ServiceBuildStatusDetails.Status?
        public var errorCode: Int64?
        public var errorMessage: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            status: Twilio.Serverless.ServiceBuildStatusDetails.Status? = nil,
            errorCode: Int64? = nil,
            errorMessage: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.status = status
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.url = url
        }
    }
}

extension Twilio.Serverless.ServiceBuildStatusDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "building": .building
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .building: "building"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Serverless.ServiceBuildStatusDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case completed
        case failed
        case other(String)
    }
}
