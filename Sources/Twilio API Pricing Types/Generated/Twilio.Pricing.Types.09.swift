public import Coder
public import Decimal
public import IETF_RFC_3986
public import ISO_4217
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3986
import JSON_ISO_4217
public import JSON_Macros

extension Twilio.Pricing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2TrunkingCountryInstance: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var isoCountry: String?
        public var terminatingPrefixPrices: [Twilio.Pricing.V2TrunkingCountryInstance.TerminatingPrefixPrices]?
        public var originatingCallPrices: [Twilio.Pricing.V2TrunkingCountryInstance.OriginatingCallPrices]?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            country: String? = nil,
            isoCountry: String? = nil,
            terminatingPrefixPrices: [Twilio.Pricing.V2TrunkingCountryInstance.TerminatingPrefixPrices]? = nil,
            originatingCallPrices: [Twilio.Pricing.V2TrunkingCountryInstance.OriginatingCallPrices]? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.country = country
            self.isoCountry = isoCountry
            self.terminatingPrefixPrices = terminatingPrefixPrices
            self.originatingCallPrices = originatingCallPrices
            self.priceUnit = priceUnit
            self.url = url
        }
    }
}

extension Twilio.Pricing.V2TrunkingCountryInstance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminatingPrefixPrices: Hashable, Sendable, JSON.Coded {
        public var originationPrefixes: [String]?
        public var destinationPrefixes: [String]?
        public var basePrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var friendlyName: String?

        public init(
            originationPrefixes: [String]? = nil,
            destinationPrefixes: [String]? = nil,
            basePrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            friendlyName: String? = nil
        ) {
            self.originationPrefixes = originationPrefixes
            self.destinationPrefixes = destinationPrefixes
            self.basePrice = basePrice
            self.currentPrice = currentPrice
            self.friendlyName = friendlyName
        }
    }
}

extension Twilio.Pricing.V2TrunkingCountryInstance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginatingCallPrices: Hashable, Sendable, JSON.Coded {
        public var basePrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var numberType: String?

        public init(basePrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, numberType: String? = nil) {
            self.basePrice = basePrice
            self.currentPrice = currentPrice
            self.numberType = numberType
        }
    }
}
