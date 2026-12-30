import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentifierConfig: Hashable, Sendable, JSON.Coded {
        @Named("idType")
        public var idType: String
        @Named("matchingAlgo")
        public var matchingAlgo: Twilio.Memory.IdentifierConfig.MatchingAlgo?
        @Named("matchingThreshold")
        public var matchingThreshold: Int64?
        public var limit: Int64?
        @Named("limitPolicy")
        public var limitPolicy: Twilio.Memory.IdentifierConfig.LimitPolicy?
        @Named("enforceUnique")
        public var enforceUnique: Bool?
        public var normalization: Twilio.Memory.IdentifierConfig.Normalization?

        public init(
            idType: String,
            matchingAlgo: Twilio.Memory.IdentifierConfig.MatchingAlgo? = nil,
            matchingThreshold: Int64? = nil,
            limit: Int64? = nil,
            limitPolicy: Twilio.Memory.IdentifierConfig.LimitPolicy? = nil,
            enforceUnique: Bool? = nil,
            normalization: Twilio.Memory.IdentifierConfig.Normalization? = nil
        ) {
            self.idType = idType
            self.matchingAlgo = matchingAlgo
            self.matchingThreshold = matchingThreshold
            self.limit = limit
            self.limitPolicy = limitPolicy
            self.enforceUnique = enforceUnique
            self.normalization = normalization
        }
    }
}

extension Twilio.Memory.IdentifierConfig.MatchingAlgo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "fuzzy": .fuzzy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .fuzzy: "fuzzy"
        case .other(let value): value
        }
    }
}

extension Twilio.Memory.IdentifierConfig.LimitPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fifo": .fifo
            case "lifo": .lifo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fifo: "fifo"
        case .lifo: "lifo"
        case .other(let value): value
        }
    }
}

extension Twilio.Memory.IdentifierConfig.Normalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone": .phone
            case "email": .email
            case "trim": .trim
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phone: "phone"
        case .email: "email"
        case .trim: "trim"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Twilio.Memory.IdentifierConfig {
    public enum MatchingAlgo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case fuzzy
        case other(String)
    }
}

extension Twilio.Memory.IdentifierConfig {
    public enum LimitPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifo
        case lifo
        case other(String)
    }
}

extension Twilio.Memory.IdentifierConfig {
    public enum Normalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case email
        case trim
        case none
        case other(String)
    }
}
