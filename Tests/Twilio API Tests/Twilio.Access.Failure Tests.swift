import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Testing
import Twilio_API

@Suite struct `Twilio.Access.Failure Tests` {}

extension `Twilio.Access.Failure Tests` {
    @Test(
        arguments: [
            (#"{"code":20404,"message":"The requested resource was not found","more_info":"https://www.twilio.com/docs/errors/20404","status":404}"#, 20404, "The requested resource was not found"),
            (#"{"code":"20001","title":"Invalid Parameter","detail":"pageSize is too large","status":400}"#, 20001, "pageSize is too large"),
            (#"{"title":"Too Many Requests"}"#, nil, "Too Many Requests"),
            ("Bad Gateway", nil, nil),
        ] as [(String, Int64?, String?)]
    )
    func `a refusal gives Twilio's code and words`(body: String, code: Int64?, reason: String?) async {
        let twilio = Twilio.Path(
            Twilio.API(sending: { _ in
                HTTP.Router.Response(status: .badRequest, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )

        await #expect(throws: Twilio.Failure.refused(.badRequest, code: code, reason: reason)) {
            _ = try await twilio.account("AC1").messages.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Twilio.Failure.refused(.badRequest, code: 21211, reason: "Invalid 'To' phone number")
        var response = HTTP.Router.Response(status: .ok)
        try Twilio.Failure.refusal.serialize(failure, into: &response)

        #expect(try Twilio.Failure.refusal.parse(&response) == failure)
    }
}
