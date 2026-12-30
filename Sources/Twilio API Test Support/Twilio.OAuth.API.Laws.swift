public import Twilio_API_OAuth

extension Twilio.OAuth.API {
    public enum Laws {}
}

extension Twilio.OAuth.API.Laws {
    public static func reads(_ call: Twilio.OAuth.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.OAuth.API.router)
    }
}
