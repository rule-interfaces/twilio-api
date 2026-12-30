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
    public struct V2TrunkingNumber: Hashable, Sendable, JSON.Coded {
        public var destinationNumber: String?
        public var originationNumber: String?
        public var country: String?
        public var isoCountry: String?
        public var terminatingPrefixPrices: [Twilio.Pricing.V2TrunkingNumber.TerminatingPrefixPrices]?
        public var originatingCallPrice: Twilio.Pricing.V2TrunkingNumber.OriginatingCallPrice?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            destinationNumber: String? = nil,
            originationNumber: String? = nil,
            country: String? = nil,
            isoCountry: String? = nil,
            terminatingPrefixPrices: [Twilio.Pricing.V2TrunkingNumber.TerminatingPrefixPrices]? = nil,
            originatingCallPrice: Twilio.Pricing.V2TrunkingNumber.OriginatingCallPrice? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.destinationNumber = destinationNumber
            self.originationNumber = originationNumber
            self.country = country
            self.isoCountry = isoCountry
            self.terminatingPrefixPrices = terminatingPrefixPrices
            self.originatingCallPrice = originatingCallPrice
            self.priceUnit = priceUnit
            self.url = url
        }
    }
}

extension Twilio.Pricing.V2TrunkingNumber {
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

extension Twilio.Pricing.V2TrunkingNumber {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OriginatingCallPrice: Hashable, Sendable, JSON.Coded {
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
