public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1BrandRegistrations: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var customerProfileBundleSid: String?
        public var a2pProfileBundleSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var brandType: String?
        public var status: Twilio.Messaging.V1BrandRegistrations.Status?
        public var tcrId: String?
        public var failureReason: String?
        public var errors: [JSON]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var brandScore: Int64?
        public var brandFeedback: [Twilio.Messaging.V1BrandRegistrations.BrandFeedback]?
        public var identityStatus: Twilio.Messaging.V1BrandRegistrations.IdentityStatus?
        @Named("russell_3000")
        public var russell3000: Bool?
        public var governmentEntity: Bool?
        public var taxExemptStatus: String?
        public var skipAutomaticSecVet: Bool?
        public var mock: Bool?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            customerProfileBundleSid: String? = nil,
            a2pProfileBundleSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            brandType: String? = nil,
            status: Twilio.Messaging.V1BrandRegistrations.Status? = nil,
            tcrId: String? = nil,
            failureReason: String? = nil,
            errors: [JSON]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            brandScore: Int64? = nil,
            brandFeedback: [Twilio.Messaging.V1BrandRegistrations.BrandFeedback]? = nil,
            identityStatus: Twilio.Messaging.V1BrandRegistrations.IdentityStatus? = nil,
            russell3000: Bool? = nil,
            governmentEntity: Bool? = nil,
            taxExemptStatus: String? = nil,
            skipAutomaticSecVet: Bool? = nil,
            mock: Bool? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.customerProfileBundleSid = customerProfileBundleSid
            self.a2pProfileBundleSid = a2pProfileBundleSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.brandType = brandType
            self.status = status
            self.tcrId = tcrId
            self.failureReason = failureReason
            self.errors = errors
            self.url = url
            self.brandScore = brandScore
            self.brandFeedback = brandFeedback
            self.identityStatus = identityStatus
            self.russell3000 = russell3000
            self.governmentEntity = governmentEntity
            self.taxExemptStatus = taxExemptStatus
            self.skipAutomaticSecVet = skipAutomaticSecVet
            self.mock = mock
            self.links = links
        }
    }
}

extension Twilio.Messaging.V1BrandRegistrations.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "APPROVED": .approved
            case "FAILED": .failed
            case "IN_REVIEW": .inReview
            case "DELETION_PENDING": .deletionPending
            case "DELETION_FAILED": .deletionFailed
            case "SUSPENDED": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .approved: "APPROVED"
        case .failed: "FAILED"
        case .inReview: "IN_REVIEW"
        case .deletionPending: "DELETION_PENDING"
        case .deletionFailed: "DELETION_FAILED"
        case .suspended: "SUSPENDED"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1BrandRegistrations.BrandFeedback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TAX_ID": .taxId
            case "STOCK_SYMBOL": .stockSymbol
            case "NONPROFIT": .nonprofit
            case "GOVERNMENT_ENTITY": .governmentEntity
            case "OTHERS": .others
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taxId: "TAX_ID"
        case .stockSymbol: "STOCK_SYMBOL"
        case .nonprofit: "NONPROFIT"
        case .governmentEntity: "GOVERNMENT_ENTITY"
        case .others: "OTHERS"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1BrandRegistrations.IdentityStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF_DECLARED": .selfDeclared
            case "UNVERIFIED": .unverified
            case "VERIFIED": .verified
            case "VETTED_VERIFIED": .vettedVerified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selfDeclared: "SELF_DECLARED"
        case .unverified: "UNVERIFIED"
        case .verified: "VERIFIED"
        case .vettedVerified: "VETTED_VERIFIED"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1BrandRegistrations {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case failed
        case inReview
        case deletionPending
        case deletionFailed
        case suspended
        case other(String)
    }
}

extension Twilio.Messaging.V1BrandRegistrations {
    public enum BrandFeedback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxId
        case stockSymbol
        case nonprofit
        case governmentEntity
        case others
        case other(String)
    }
}

extension Twilio.Messaging.V1BrandRegistrations {
    public enum IdentityStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selfDeclared
        case unverified
        case verified
        case vettedVerified
        case other(String)
    }
}
