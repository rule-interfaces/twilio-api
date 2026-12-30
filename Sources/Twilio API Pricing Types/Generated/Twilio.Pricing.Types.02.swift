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
    public struct V1MessagingCountryInstance: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var isoCountry: String?
        public var outboundSmsPrices: [Twilio.Pricing.V1MessagingCountryInstance.OutboundSmsPrices]?
        public var inboundSmsPrices: [Twilio.Pricing.V1MessagingCountryInstance.InboundSmsPrices]?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            country: String? = nil,
            isoCountry: String? = nil,
            outboundSmsPrices: [Twilio.Pricing.V1MessagingCountryInstance.OutboundSmsPrices]? = nil,
            inboundSmsPrices: [Twilio.Pricing.V1MessagingCountryInstance.InboundSmsPrices]? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.country = country
            self.isoCountry = isoCountry
            self.outboundSmsPrices = outboundSmsPrices
            self.inboundSmsPrices = inboundSmsPrices
            self.priceUnit = priceUnit
            self.url = url
        }
    }
}

extension Twilio.Pricing.V1MessagingCountryInstance.OutboundSmsPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prices: Hashable, Sendable, JSON.Coded {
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

extension Twilio.Pricing.V1MessagingCountryInstance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundSmsPrices: Hashable, Sendable, JSON.Coded {
        public var carrier: String?
        public var mcc: String?
        public var mnc: String?
        public var prices: [Twilio.Pricing.V1MessagingCountryInstance.OutboundSmsPrices.Prices]?

        public init(carrier: String? = nil, mcc: String? = nil, mnc: String? = nil, prices: [Twilio.Pricing.V1MessagingCountryInstance.OutboundSmsPrices.Prices]? = nil) {
            self.carrier = carrier
            self.mcc = mcc
            self.mnc = mnc
            self.prices = prices
        }
    }
}

extension Twilio.Pricing.V1MessagingCountryInstance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundSmsPrices: Hashable, Sendable, JSON.Coded {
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
