import Twilio_API_Taskrouter

extension Examples {
    static let taskrouter: [String: Reading] = [
        "taskrouter_v1 taskrouter.v1.workspace.activity": reading(Twilio.Taskrouter.WorkspaceActivity.self),
        "taskrouter_v1 taskrouter.v1.workspace.event": reading(Twilio.Taskrouter.WorkspaceEvent.self),
        "taskrouter_v1 taskrouter.v1.workspace.task": reading(Twilio.Taskrouter.WorkspaceTask.self),
        "taskrouter_v1 taskrouter.v1.workspace.task_channel": reading(Twilio.Taskrouter.WorkspaceTaskChannel.self),
        "taskrouter_v1 taskrouter.v1.workspace.task_queue": reading(Twilio.Taskrouter.WorkspaceTaskQueue.self),
        "taskrouter_v1 taskrouter.v1.workspace.task_queue.task_queue_bulk_real_time_statistics": reading(Twilio.Taskrouter.WorkspaceTaskQueueBulkRealTimeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.task_queue.task_queue_cumulative_statistics": reading(Twilio.Taskrouter.WorkspaceTaskQueueCumulativeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.task_queue.task_queue_real_time_statistics": reading(Twilio.Taskrouter.WorkspaceTaskQueueRealTimeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.task_queue.task_queue_statistics": reading(Twilio.Taskrouter.WorkspaceTaskQueueStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.task_queue.task_queues_statistics": reading(Twilio.Taskrouter.WorkspaceTaskQueueTaskQueuesStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.task.task_reservation": reading(Twilio.Taskrouter.WorkspaceTaskReservation.self),
        "taskrouter_v1 taskrouter.v1.workspace.worker": reading(Twilio.Taskrouter.WorkspaceWorker.self),
        "taskrouter_v1 taskrouter.v1.workspace.worker.worker_channel": reading(Twilio.Taskrouter.WorkspaceWorkerChannel.self),
        "taskrouter_v1 taskrouter.v1.workspace.worker.worker_instance_statistics": reading(Twilio.Taskrouter.WorkspaceWorkerInstanceStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.worker.worker_reservation": reading(Twilio.Taskrouter.WorkspaceWorkerReservation.self),
        "taskrouter_v1 taskrouter.v1.workspace.worker.worker_statistics": reading(Twilio.Taskrouter.WorkspaceWorkerStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.worker.workers_cumulative_statistics": reading(Twilio.Taskrouter.WorkspaceWorkerWorkersCumulativeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.worker.workers_real_time_statistics": reading(Twilio.Taskrouter.WorkspaceWorkerWorkersRealTimeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.workflow": reading(Twilio.Taskrouter.WorkspaceWorkflow.self),
        "taskrouter_v1 taskrouter.v1.workspace.workflow.workflow_cumulative_statistics": reading(Twilio.Taskrouter.WorkspaceWorkflowCumulativeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.workflow.workflow_real_time_statistics": reading(Twilio.Taskrouter.WorkspaceWorkflowRealTimeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.workflow.workflow_statistics": reading(Twilio.Taskrouter.WorkspaceWorkflowStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace": reading(Twilio.Taskrouter.Workspace.self),
        "taskrouter_v1 taskrouter.v1.workspace.workspace_cumulative_statistics": reading(Twilio.Taskrouter.WorkspaceCumulativeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.workspace_real_time_statistics": reading(Twilio.Taskrouter.WorkspaceRealTimeStatistics.self),
        "taskrouter_v1 taskrouter.v1.workspace.workspace_statistics": reading(Twilio.Taskrouter.WorkspaceStatistics.self),
    ]
}
