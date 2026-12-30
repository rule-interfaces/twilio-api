public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            func update(accountSid: String, callSid: String, sid: String, _ request: TwilioContracts1.Accounts.Calls.Payments.Request.Update) async throws(Twilio.Failure) -> Twilio.CallPayments
            func create(accountSid: String, callSid: String, _ request: TwilioContracts1.Accounts.Calls.Payments.Request.Create) async throws(Twilio.Failure) -> Twilio.CallPayments
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Payments: HTTP.Interface {}

extension TwilioContracts1.Accounts.Calls.Payments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Payments.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Payments.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Payments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Payments"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Payments.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Payments {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Calls.Payments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("IdempotencyKey")
        public var idempotencyKey: String
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("BankAccountType")
        public var bankAccountType: TwilioContracts1.Accounts.Calls.Payments.Request.Create.BankAccountType?
        @Named("ChargeAmount")
        public var chargeAmount: Double?
        @Named("Currency")
        public var currency: String?
        @Named("Description")
        public var description: String?
        @Named("Input")
        public var input: String?
        @Named("MinPostalCodeLength")
        public var minPostalCodeLength: Int64?
        @Named("Parameter")
        public var parameter: [String: String]?
        @Named("PaymentConnector")
        public var paymentConnector: String?
        @Named("PaymentMethod")
        public var paymentMethod: TwilioContracts1.Accounts.Calls.Payments.Request.Create.PaymentMethod?
        @Named("PostalCode")
        public var postalCode: Bool?
        @Named("SecurityCode")
        public var securityCode: Bool?
        @Named("Timeout")
        public var timeout: Int64?
        @Named("TokenType")
        public var tokenType: TwilioContracts1.Accounts.Calls.Payments.Request.Create.TokenType?
        @Named("ValidCardTypes")
        public var validCardTypes: String?
        @Named("RequireMatchingInputs")
        public var requireMatchingInputs: String?
        @Named("Confirmation")
        public var confirmation: TwilioContracts1.Accounts.Calls.Payments.Request.Create.Confirmation?

        public init(
            idempotencyKey: String,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            bankAccountType: TwilioContracts1.Accounts.Calls.Payments.Request.Create.BankAccountType? = nil,
            chargeAmount: Double? = nil,
            currency: String? = nil,
            description: String? = nil,
            input: String? = nil,
            minPostalCodeLength: Int64? = nil,
            parameter: [String: String]? = nil,
            paymentConnector: String? = nil,
            paymentMethod: TwilioContracts1.Accounts.Calls.Payments.Request.Create.PaymentMethod? = nil,
            postalCode: Bool? = nil,
            securityCode: Bool? = nil,
            timeout: Int64? = nil,
            tokenType: TwilioContracts1.Accounts.Calls.Payments.Request.Create.TokenType? = nil,
            validCardTypes: String? = nil,
            requireMatchingInputs: String? = nil,
            confirmation: TwilioContracts1.Accounts.Calls.Payments.Request.Create.Confirmation? = nil
        ) {
            self.idempotencyKey = idempotencyKey
            self.statusCallback = statusCallback
            self.bankAccountType = bankAccountType
            self.chargeAmount = chargeAmount
            self.currency = currency
            self.description = description
            self.input = input
            self.minPostalCodeLength = minPostalCodeLength
            self.parameter = parameter
            self.paymentConnector = paymentConnector
            self.paymentMethod = paymentMethod
            self.postalCode = postalCode
            self.securityCode = securityCode
            self.timeout = timeout
            self.tokenType = tokenType
            self.validCardTypes = validCardTypes
            self.requireMatchingInputs = requireMatchingInputs
            self.confirmation = confirmation
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("IdempotencyKey")
        public var idempotencyKey: String
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("Capture")
        public var capture: TwilioContracts1.Accounts.Calls.Payments.Request.Update.Capture?
        @Named("Status")
        public var status: TwilioContracts1.Accounts.Calls.Payments.Request.Update.Status?

        public init(
            idempotencyKey: String,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            capture: TwilioContracts1.Accounts.Calls.Payments.Request.Update.Capture? = nil,
            status: TwilioContracts1.Accounts.Calls.Payments.Request.Update.Status? = nil
        ) {
            self.idempotencyKey = idempotencyKey
            self.statusCallback = statusCallback
            self.capture = capture
            self.status = status
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Create.BankAccountType {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Create.PaymentMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Create.TokenType {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Create.Confirmation {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Create {
    public enum BankAccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case consumerChecking = "consumer-checking"
        case consumerSavings = "consumer-savings"
        case commercialChecking = "commercial-checking"
    }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Create {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case creditCard = "credit-card"
        case achDebit = "ach-debit"
    }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Create {
    public enum TokenType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one-time"
        case reusable
        case paymentMethod = "payment-method"
    }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Create {
    public enum Confirmation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Update.Capture {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Update {
    public enum Capture: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paymentCardNumber = "payment-card-number"
        case expirationDate = "expiration-date"
        case securityCode = "security-code"
        case postalCode = "postal-code"
        case bankRoutingNumber = "bank-routing-number"
        case bankAccountNumber = "bank-account-number"
        case paymentCardNumberMatcher = "payment-card-number-matcher"
        case expirationDateMatcher = "expiration-date-matcher"
        case securityCodeMatcher = "security-code-matcher"
        case postalCodeMatcher = "postal-code-matcher"
    }
}

extension TwilioContracts1.Accounts.Calls.Payments.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complete
        case cancel
    }
}
