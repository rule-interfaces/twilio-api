import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebUrlFilters: Hashable, Sendable, JSON.Coded {
        @Named("includePatterns")
        public var includePatterns: [String]?
        @Named("excludePatterns")
        public var excludePatterns: [String]?

        public init(includePatterns: [String]? = nil, excludePatterns: [String]? = nil) {
            self.includePatterns = includePatterns
            self.excludePatterns = excludePatterns
        }
    }
}
