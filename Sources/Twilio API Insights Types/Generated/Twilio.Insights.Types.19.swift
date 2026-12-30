import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDefinition: Hashable, Sendable, JSON.Coded {
        public var measures: [String]?
        public var dimensions: [String]?
        public var filters: [Twilio.Insights.QueryDefinition.Filters]?
        @Named("orderBy")
        public var orderBy: [Twilio.Insights.QueryDefinition.OrderBy]?

        public init(measures: [String]? = nil, dimensions: [String]? = nil, filters: [Twilio.Insights.QueryDefinition.Filters]? = nil, orderBy: [Twilio.Insights.QueryDefinition.OrderBy]? = nil) {
            self.measures = measures
            self.dimensions = dimensions
            self.filters = filters
            self.orderBy = orderBy
        }
    }
}

extension Twilio.Insights.QueryDefinition.Filters.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            case "EQ": .eq
            case "NE": .ne
            case "GT": .gt
            case "LT": .lt
            case "IN": .`in`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .eq: "EQ"
        case .ne: "NE"
        case .gt: "GT"
        case .lt: "LT"
        case .`in`: "IN"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.QueryDefinition.Filters.Expressions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            case "EQ": .eq
            case "NE": .ne
            case "GT": .gt
            case "LT": .lt
            case "IN": .`in`
            case "CONTAINS": .contains
            case "NOT_CONTAINS": .notContains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .eq: "EQ"
        case .ne: "NE"
        case .gt: "GT"
        case .lt: "LT"
        case .`in`: "IN"
        case .contains: "CONTAINS"
        case .notContains: "NOT_CONTAINS"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.QueryDefinition.Filters.Expressions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case eq
        case ne
        case gt
        case lt
        case `in`
        case contains
        case notContains
        case other(String)
    }
}

extension Twilio.Insights.QueryDefinition.Filters {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case eq
        case ne
        case gt
        case lt
        case `in`
        case other(String)
    }
}

extension Twilio.Insights.QueryDefinition.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expressions: Hashable, Sendable, JSON.Coded {
        public var op: Twilio.Insights.QueryDefinition.Filters.Expressions.Op
        public var field: String
        public var values: [String]?

        public init(op: Twilio.Insights.QueryDefinition.Filters.Expressions.Op, field: String, values: [String]? = nil) {
            self.op = op
            self.field = field
            self.values = values
        }
    }
}

extension Twilio.Insights.QueryDefinition.OrderBy.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASC": .asc
            case "DESC": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "ASC"
        case .desc: "DESC"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.QueryDefinition.OrderBy {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Twilio.Insights.QueryDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        public var expressions: [Twilio.Insights.QueryDefinition.Filters.Expressions]
        public var op: Twilio.Insights.QueryDefinition.Filters.Op?

        public init(expressions: [Twilio.Insights.QueryDefinition.Filters.Expressions], op: Twilio.Insights.QueryDefinition.Filters.Op? = nil) {
            self.expressions = expressions
            self.op = op
        }
    }
}

extension Twilio.Insights.QueryDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderBy: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var direction: Twilio.Insights.QueryDefinition.OrderBy.Direction?

        public init(field: String? = nil, direction: Twilio.Insights.QueryDefinition.OrderBy.Direction? = nil) {
            self.field = field
            self.direction = direction
        }
    }
}
