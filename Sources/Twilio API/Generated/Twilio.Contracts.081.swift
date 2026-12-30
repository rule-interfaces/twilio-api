public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Payments: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account.Call {
    public var payments: Twilio.Path.Account.Call.Payments { .init(contract: contract, accountSid: accountSid, callSid: callSid) }
}

extension Twilio.Path.Account.Call.Payments {
    public func create(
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
    ) async throws(Twilio.Failure) -> Twilio.CallPayments {
        try await self.contract.accounts.calls.payments.create(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Payments.Request.Create(
                idempotencyKey: idempotencyKey,
                statusCallback: statusCallback,
                bankAccountType: bankAccountType,
                chargeAmount: chargeAmount,
                currency: currency,
                description: description,
                input: input,
                minPostalCodeLength: minPostalCodeLength,
                parameter: parameter,
                paymentConnector: paymentConnector,
                paymentMethod: paymentMethod,
                postalCode: postalCode,
                securityCode: securityCode,
                timeout: timeout,
                tokenType: tokenType,
                validCardTypes: validCardTypes,
                requireMatchingInputs: requireMatchingInputs,
                confirmation: confirmation
            )
        )
    }
}
