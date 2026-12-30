public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShortCodeApplicationResponsePage: Hashable, Sendable, JSON.Coded {
        public var totalElements: Int64?
        public var totalPages: Int64?
        public var currentPage: Int64?
        public var perPage: Int64?
        public var hasNext: Bool?
        public var hasPrev: Bool?
        public var results: [Twilio.Numbers.ShortCodeApplication]?

        public init(
            totalElements: Int64? = nil,
            totalPages: Int64? = nil,
            currentPage: Int64? = nil,
            perPage: Int64? = nil,
            hasNext: Bool? = nil,
            hasPrev: Bool? = nil,
            results: [Twilio.Numbers.ShortCodeApplication]? = nil
        ) {
            self.totalElements = totalElements
            self.totalPages = totalPages
            self.currentPage = currentPage
            self.perPage = perPage
            self.hasNext = hasNext
            self.hasPrev = hasPrev
            self.results = results
        }
    }
}
