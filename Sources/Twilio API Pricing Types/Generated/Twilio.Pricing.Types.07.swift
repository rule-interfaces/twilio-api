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
    public struct V1VoiceNumber: Hashable, Sendable, JSON.Coded {
        public var number: String?
        public var country: String?
        public var isoCountry: String?
        public var outboundCallPrice: Twilio.Pricing.V1VoiceNumber.OutboundCallPrice?
        public var inboundCallPrice: Twilio.Pricing.V1VoiceNumber.InboundCallPrice?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            number: String? = nil,
            country: String? = nil,
            isoCountry: String? = nil,
            outboundCallPrice: Twilio.Pricing.V1VoiceNumber.OutboundCallPrice? = nil,
            inboundCallPrice: Twilio.Pricing.V1VoiceNumber.InboundCallPrice? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.number = number
            self.country = country
            self.isoCountry = isoCountry
            self.outboundCallPrice = outboundCallPrice
            self.inboundCallPrice = inboundCallPrice
            self.priceUnit = priceUnit
            self.url = url
        }
    }
}

extension Twilio.Pricing.V1VoiceNumber {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundCallPrice: Hashable, Sendable, JSON.Coded {
        public var basePrice: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(basePrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, currentPrice: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.basePrice = basePrice
            self.currentPrice = currentPrice
        }
    }
}

extension Twilio.Pricing.V1VoiceNumber {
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
