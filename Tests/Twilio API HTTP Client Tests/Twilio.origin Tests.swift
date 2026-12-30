#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Twilio_API
    import Twilio_API_HTTP_Client
    import Twilio_API_Organizations

    @Suite struct `Twilio.origin Tests` {}

    extension `Twilio.origin Tests` {
        private static func sent(_ call: (HTTP.Client) async throws -> Void) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .forbidden)
            }
            await #expect(throws: Twilio.Failure.self) { try await call(network) }
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `a message is sent as one whole request, with the credentials of the account`() async throws {
            let request = try await Self.sent { network in
                let client = try Twilio.client(at: Twilio.origin(of: .api), credentials: .account("AC1", token: "secret"), over: network)
                _ = try await Twilio.Path(Twilio.API(over: client)).account("AC1").messages.create(
                    to: "+15555550100",
                    from: "+15555550101",
                    body: "Hello & welcome"
                )
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.twilio.com/2010-04-01/Accounts/AC1/Messages.json")
            #expect(request.headers[.authorization].map(\.text) == ["Basic QUMxOnNlY3JldA=="])
            #expect(request.headers[.contentType].map(\.text) == ["application/x-www-form-urlencoded"])
            let body = String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
            #expect(Set(body.split(separator: "&")) == ["To=%2B15555550100", "From=%2B15555550101", "Body=Hello+%26+welcome"])
        }

        @Test
        func `a client with an access token sends it as a bearer token`() async throws {
            let request = try await Self.sent { network in
                let client = try Twilio.client(at: Twilio.origin(of: .organizations), token: "token", over: network)
                _ = try await Twilio.Organizations.Path(Twilio.Organizations.API(over: client)).organization("OR1").accounts.list()
            }

            #expect(request.target.reference == "https://preview-iam.twilio.com/Organizations/OR1/Accounts")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
        }

        @Test(arguments: Twilio.Service.allCases)
        func `each service has an address`(service: Twilio.Service) throws {
            #expect(try Twilio.origin(of: service).description == "https://\(service.rawValue).twilio.com")
        }

        @Test
        func `credentials do not print their secret`() {
            #expect(!"\(Twilio.Credentials.key("SK1", secret: "hush"))".contains("hush"))
            #expect(!String(reflecting: Twilio.Credentials.account("AC1", token: "hush")).contains("hush"))
        }
    }
#endif
