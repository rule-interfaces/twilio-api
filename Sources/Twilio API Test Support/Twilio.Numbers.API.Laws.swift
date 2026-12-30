public import Twilio_API_Numbers

extension Twilio.Numbers.API {
    public enum Laws {}
}

extension Twilio.Numbers.API.Laws {
    public static func reads(_ call: Twilio.Numbers.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Numbers.API.router)
    }
}
