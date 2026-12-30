import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing
import Twilio_API
import Twilio_API_Test_Support

@Suite struct `Twilio.API.Laws Tests` {}

extension `Twilio.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Twilio.API.Call = .accounts(.messages(.get(.init(accountSid: "AC1", messageSid: "SM1"))))
        let address = "/2010-04-01/Accounts/AC1/Messages/SM1.json"
        let api = Twilio.API(sending: { request in
            guard request.target.reference == address else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"sid":"SM1","body":"Hello"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Twilio.API.router.request(for: call).target.reference == address)
        #expect(try Twilio.API.Laws.reads(call))
        #expect(try await Twilio.Path(api).account("AC1").message("SM1").get().body == "Hello")
    }
}
