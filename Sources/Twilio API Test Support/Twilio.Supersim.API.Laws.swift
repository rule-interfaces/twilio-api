public import Twilio_API_Supersim

extension Twilio.Supersim.API {
    public enum Laws {}
}

extension Twilio.Supersim.API.Laws {
    public static func reads(_ call: Twilio.Supersim.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Supersim.API.router)
    }
}
