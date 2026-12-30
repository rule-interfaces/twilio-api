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
    public struct V2VoiceNumber: Hashable, Sendable, JSON.Coded {
        public var destinationNumber: String?
        public var originationNumber: String?
        public var country: String?
        public var isoCountry: String?
        public var outboundCallPrices: [Twilio.Pricing.V2VoiceNumber.OutboundCallPrices]?
        public var inboundCallPrice: Twilio.Pricing.V2VoiceNumber.InboundCallPrice?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            destinationNumber: String? = nil,
            originationNumber: String? = nil,
            country: String? = nil,
            isoCountry: String? = nil,
            outboundCallPrices: [Twilio.Pricing.V2VoiceNumber.OutboundCallPrices]? = nil,
            inboundCallPrice: Twilio.Pricing.V2VoiceNumber.InboundCallPrice? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.destinationNumber = destinationNumber
            self.originationNumber = originationNumber
            self.country = country
            self.isoCountry = isoCountry
            self.outboundCallPrices = outboundCallPrices
            self.inboundCallPrice = inboundCallPrice
            self.priceUnit = priceUnit
            self.url = url
        }
    }
}

extension Twilio.Pricing.V2VoiceNumber {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundCallPrices: Hashable, Sendable, JSON.Coded {
        public var basePrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var originationPrefixes: [String]?

        public init(basePrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, originationPrefixes: [String]? = nil) {
            self.basePrice = basePrice
            self.currentPrice = currentPrice
            self.originationPrefixes = originationPrefixes
        }
    }
}

extension Twilio.Pricing.V2VoiceNumber {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundCallPrice: Hashable, Sendable, JSON.Coded {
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
