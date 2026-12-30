public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Serverless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceBuild: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var status: Twilio.Serverless.ServiceBuild.Status?
        public var assetVersions: [JSON]?
        public var functionVersions: [JSON]?
        public var dependencies: [JSON]?
        public var runtime: Twilio.Serverless.ServiceBuild.Runtime?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            status: Twilio.Serverless.ServiceBuild.Status? = nil,
            assetVersions: [JSON]? = nil,
            functionVersions: [JSON]? = nil,
            dependencies: [JSON]? = nil,
            runtime: Twilio.Serverless.ServiceBuild.Runtime? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.status = status
            self.assetVersions = assetVersions
            self.functionVersions = functionVersions
            self.dependencies = dependencies
            self.runtime = runtime
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Serverless.ServiceBuild.Status {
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

extension Twilio.Serverless.ServiceBuild.Runtime {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "node8": .node8
            case "node10": .node10
            case "node12": .node12
            case "node14": .node14
            case "node16": .node16
            case "node18": .node18
            case "node20": .node20
            case "node22": .node22
            case "node24": .node24
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .node8: "node8"
        case .node10: "node10"
        case .node12: "node12"
        case .node14: "node14"
        case .node16: "node16"
        case .node18: "node18"
        case .node20: "node20"
        case .node22: "node22"
        case .node24: "node24"
        case .other(let value): value
        }
    }
}

extension Twilio.Serverless.ServiceBuild {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case building
        case completed
        case failed
        case other(String)
    }
}

extension Twilio.Serverless.ServiceBuild {
    public enum Runtime: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case node8
        case node10
        case node12
        case node14
        case node16
        case node18
        case node20
        case node22
        case node24
        case other(String)
    }
}
