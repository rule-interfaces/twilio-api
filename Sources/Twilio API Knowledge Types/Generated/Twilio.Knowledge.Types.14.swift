public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSourceDetails: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Knowledge.WebSourceDetails.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("crawlDepth")
        public var crawlDepth: Int64?
        @Named("crawlPeriod")
        public var crawlPeriod: Twilio.Knowledge.WebSourceDetails.CrawlPeriod?
        public var errors: [Twilio.Knowledge.KnowledgeErrorGroup]?
        @Named("urlFilters")
        public var urlFilters: Twilio.Knowledge.WebUrlFilters?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            crawlDepth: Int64? = nil,
            crawlPeriod: Twilio.Knowledge.WebSourceDetails.CrawlPeriod? = nil,
            errors: [Twilio.Knowledge.KnowledgeErrorGroup]? = nil,
            urlFilters: Twilio.Knowledge.WebUrlFilters? = nil
        ) {
            self.url = url
            self.crawlDepth = crawlDepth
            self.crawlPeriod = crawlPeriod
            self.errors = errors
            self.urlFilters = urlFilters
            self.type = .web
        }

        private init(
            type: Twilio.Knowledge.WebSourceDetails.TypeValue,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            crawlDepth: Int64?,
            crawlPeriod: Twilio.Knowledge.WebSourceDetails.CrawlPeriod?,
            errors: [Twilio.Knowledge.KnowledgeErrorGroup]?,
            urlFilters: Twilio.Knowledge.WebUrlFilters?
        ) {
            self.type = type
            self.url = url
            self.crawlDepth = crawlDepth
            self.crawlPeriod = crawlPeriod
            self.errors = errors
            self.urlFilters = urlFilters
        }
    }
}

extension Twilio.Knowledge.WebSourceDetails.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Knowledge.WebSourceDetails.CrawlPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WEEKLY": .weekly
            case "BIWEEKLY": .biweekly
            case "MONTHLY": .monthly
            case "NEVER": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "WEEKLY"
        case .biweekly: "BIWEEKLY"
        case .monthly: "MONTHLY"
        case .never: "NEVER"
        case .other(let value): value
        }
    }
}

extension Twilio.Knowledge.WebSourceDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case web = "Web"
    }
}

extension Twilio.Knowledge.WebSourceDetails {
    public enum CrawlPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case biweekly
        case monthly
        case never
        case other(String)
    }
}
