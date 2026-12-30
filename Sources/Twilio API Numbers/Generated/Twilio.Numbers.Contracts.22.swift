import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func get(
                bulkHostingSid: String,
                _ query: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Request.GetQuery
            ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2BulkHostedNumberOrder
            func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2BulkHostedNumberOrder
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk: HTTP.Interface {}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/HostedNumber/Orders/Bulk"
        \.bulkHostingSid
        HTTP.Query.form(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Request.GetQuery.self)
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/HostedNumber/Orders/Bulk"
        HTTP.Body.json(JSON.self)
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("OrderStatus")
        public var orderStatus: String?

        public init(orderStatus: String? = nil) {
            self.orderStatus = orderStatus
        }
    }
}
