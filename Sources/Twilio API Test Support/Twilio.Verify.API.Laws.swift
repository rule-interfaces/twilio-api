public import Twilio_API_Verify

extension Twilio.Verify.API {
    public enum Laws {}
}

extension Twilio.Verify.API.Laws {
    public static func reads(_ call: Twilio.Verify.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Verify.API.router)
    }
}
