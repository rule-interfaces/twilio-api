public import Twilio_API_Frontline

extension Twilio.Frontline.API {
    public enum Laws {}
}

extension Twilio.Frontline.API.Laws {
    public static func reads(_ call: Twilio.Frontline.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Frontline.API.router)
    }
}
