public import Twilio_API_Trusthub

extension Twilio.Trusthub.API {
    public enum Laws {}
}

extension Twilio.Trusthub.API.Laws {
    public static func reads(_ call: Twilio.Trusthub.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Trusthub.API.router)
    }
}
