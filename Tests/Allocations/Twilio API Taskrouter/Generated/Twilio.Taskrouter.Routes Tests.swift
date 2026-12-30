#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Taskrouter

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Get.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Update.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Update.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Delete.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Delete.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Activities.List.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Activities.List.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Create.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Create.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Events.Get.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Events.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Events.List.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Events.List.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.List.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.List.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Update.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Update.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.List.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.List.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Create.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Create.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Get.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Update.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Update.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Delete.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Delete.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Get.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Update.route", expected: 3) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Update.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Delete.route", expected: 3) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Delete.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.List.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.List.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Create.route", expected: 3) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Create.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics.Create.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics.Create.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.List.route", expected: 3) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.List.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.List.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.List.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Create.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Create.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Get.route", expected: 4) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Update.route", expected: 4) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Update.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Delete.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Delete.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.List.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.List.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Update.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Update.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.GetWorkspaceSidWorkerSid.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.GetWorkspaceSidWorkerSid.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.GetWorkspaceSidQuery.route", expected: 3) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.GetWorkspaceSidQuery.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.List.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.List.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Update.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Update.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.CumulativeStatistics.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.CumulativeStatistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.RealTimeStatistics.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.RealTimeStatistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.List.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.List.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Create.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Create.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Get.route", expected: 4) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Update.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Update.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Delete.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Delete.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.CumulativeStatistics.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.CumulativeStatistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.RealTimeStatistics.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.RealTimeStatistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Statistics.Get.route", expected: 4) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Statistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.List.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.List.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Create.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Get.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Update.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Update.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Delete.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Delete.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.CumulativeStatistics.Get.route", expected: 3) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.CumulativeStatistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.RealTimeStatistics.Get.route", expected: 3) {
                Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.RealTimeStatistics.Get.route)
            }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Statistics.Get.route", expected: 3) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Statistics.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.List.route", expected: 2) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.List.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Create.route", expected: 2) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Create.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Get.route", expected: 2) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Get.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Update.route", expected: 2) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Update.route) }
            Self.record("TwilioTaskrouterContracts.API.V1.Workspaces.Delete.route", expected: 2) { Benchmark.consume(TwilioTaskrouterContracts.API.V1.Workspaces.Delete.route) }
        }
    }
#endif
