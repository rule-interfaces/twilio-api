#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Organizations

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioOrganizationsContracts.API.Organizations.Scim.Users.List.route", expected: 3) {
                Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.Scim.Users.List.route)
            }
            Self.record("TwilioOrganizationsContracts.API.Organizations.Scim.Users.Create.route", expected: 3) {
                Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Create.route)
            }
            Self.record("TwilioOrganizationsContracts.API.Organizations.Scim.Users.Get.route", expected: 3) { Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Get.route) }
            Self.record("TwilioOrganizationsContracts.API.Organizations.Scim.Users.Update.route", expected: 3) {
                Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Update.route)
            }
            Self.record("TwilioOrganizationsContracts.API.Organizations.Scim.Users.Patch.route", expected: 3) {
                Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Patch.route)
            }
            Self.record("TwilioOrganizationsContracts.API.Organizations.Scim.Users.Delete.route", expected: 3) {
                Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.Scim.Users.Delete.route)
            }
            Self.record("TwilioOrganizationsContracts.API.Organizations.Accounts.List.route", expected: 3) { Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.Accounts.List.route) }
            Self.record("TwilioOrganizationsContracts.API.Organizations.Accounts.Get.route", expected: 3) { Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.Accounts.Get.route) }
            Self.record("TwilioOrganizationsContracts.API.Organizations.RoleAssignments.List.route", expected: 3) {
                Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.RoleAssignments.List.route)
            }
            Self.record("TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Create.route", expected: 3) {
                Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Create.route)
            }
            Self.record("TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Delete.route", expected: 3) {
                Benchmark.consume(TwilioOrganizationsContracts.API.Organizations.RoleAssignments.Delete.route)
            }
            Self.record("TwilioOrganizationsContracts.API.V1.Authorize.Get.route", expected: 2) { Benchmark.consume(TwilioOrganizationsContracts.API.V1.Authorize.Get.route) }
            Self.record("TwilioOrganizationsContracts.API.V1.Token.Create.route", expected: 2) { Benchmark.consume(TwilioOrganizationsContracts.API.V1.Token.Create.route) }
        }
    }
#endif
